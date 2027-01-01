// SPDX-License-Identifier: AGPL-3.0-or-later

use std::io;
use std::net::SocketAddr;
use std::sync::Arc;
use std::time::Duration;

use futures_util::StreamExt;
use futures_util::stream::FuturesUnordered;
use rustls_platform_verifier::BuilderVerifierExt;
use tokio::net::{TcpStream, lookup_host};
use tokio::time::{sleep, timeout};
use tokio_tungstenite::tungstenite::Error;
use tokio_tungstenite::tungstenite::protocol::WebSocketConfig;
use tokio_tungstenite::{Connector, MaybeTlsStream, WebSocketStream, client_async_tls_with_config};
use url::{Host, Url};

pub type Socket = WebSocketStream<MaybeTlsStream<TcpStream>>;

const OPEN_TIMEOUT: Duration = Duration::from_secs(8);
const ATTEMPT_DELAY: Duration = Duration::from_millis(250);
const FRAME_BYTES_MAX: usize = 4 * 1024 * 1024 + 16;

pub fn tls() -> Option<Connector> {
    let provider = Arc::new(rustls::crypto::aws_lc_rs::default_provider());
    let config = rustls::ClientConfig::builder_with_provider(provider)
        .with_safe_default_protocol_versions()
        .ok()?
        .with_platform_verifier()
        .ok()?
        .with_no_client_auth();
    Some(Connector::Rustls(Arc::new(config)))
}

pub async fn open(url: &Url, connector: Option<Connector>) -> Result<Socket, Error> {
    timeout(OPEN_TIMEOUT, connect(url, connector))
        .await
        .unwrap_or_else(|_| Err(Error::Io(io::ErrorKind::TimedOut.into())))
}

async fn connect(url: &Url, connector: Option<Connector>) -> Result<Socket, Error> {
    let config = WebSocketConfig::default()
        .max_message_size(Some(FRAME_BYTES_MAX))
        .max_frame_size(Some(FRAME_BYTES_MAX));
    let stream = first_connected(interleaved(resolve(url).await?)).await?;
    stream.set_nodelay(true)?;
    client_async_tls_with_config(url.as_str(), stream, Some(config), connector)
        .await
        .map(|(socket, _)| socket)
}

async fn resolve(url: &Url) -> io::Result<Vec<SocketAddr>> {
    let port = url
        .port_or_known_default()
        .ok_or(io::ErrorKind::InvalidInput)?;
    match url.host().ok_or(io::ErrorKind::InvalidInput)? {
        Host::Domain(name) => Ok(lookup_host((name, port)).await?.collect()),
        Host::Ipv4(ip) => Ok(vec![(ip, port).into()]),
        Host::Ipv6(ip) => Ok(vec![(ip, port).into()]),
    }
}

fn interleaved(addresses: Vec<SocketAddr>) -> Vec<SocketAddr> {
    let count = addresses.len();
    let leads_v6 = addresses.first().is_some_and(SocketAddr::is_ipv6);
    let (leading, others): (Vec<_>, Vec<_>) = addresses
        .into_iter()
        .partition(|address| address.is_ipv6() == leads_v6);
    let (mut leading, mut others) = (leading.into_iter(), others.into_iter());
    let mut ordered = Vec::with_capacity(count);
    while ordered.len() < count {
        ordered.extend(leading.next());
        ordered.extend(others.next());
    }
    ordered
}

async fn first_connected(addresses: Vec<SocketAddr>) -> io::Result<TcpStream> {
    let mut waiting = addresses.into_iter();
    let mut attempts = FuturesUnordered::new();
    let mut failure = io::Error::from(io::ErrorKind::AddrNotAvailable);
    loop {
        attempts.extend(waiting.next().map(TcpStream::connect));
        if attempts.is_empty() {
            return Err(failure);
        }
        tokio::select! {
            Some(attempt) = attempts.next() => match attempt {
                Ok(stream) => return Ok(stream),
                Err(error) => failure = error,
            },
            () = sleep(ATTEMPT_DELAY), if waiting.len() > 0 => {}
        }
    }
}

#[cfg(test)]
mod tests {
    use std::time::Instant;

    use tokio::net::TcpListener;

    use super::*;

    const NEVER_ANSWERS: ([u8; 4], u16) = ([192, 0, 2, 1], 443);

    #[test]
    fn address_families_take_turns() {
        let v6 = |port| SocketAddr::from(([0, 0, 0, 0, 0, 0, 0, 1], port));
        let v4 = |port| SocketAddr::from(([127, 0, 0, 1], port));
        assert_eq!(
            interleaved(vec![v6(1), v6(2), v6(3), v4(1), v4(2)]),
            [v6(1), v4(1), v6(2), v4(2), v6(3)]
        );
        assert_eq!(interleaved(vec![v4(1), v6(1)]), [v4(1), v6(1)]);
        assert!(interleaved(Vec::new()).is_empty());
    }

    #[tokio::test]
    async fn an_address_that_never_answers_does_not_hold_up_the_next() {
        let listener = TcpListener::bind("127.0.0.1:0").await.expect("a listener");
        let answers = listener.local_addr().expect("its address");
        let started = Instant::now();
        let stream = first_connected(vec![NEVER_ANSWERS.into(), answers])
            .await
            .expect("a connection");
        assert_eq!(stream.peer_addr().expect("the other end"), answers);
        assert!(started.elapsed() < Duration::from_secs(2));
    }

    #[tokio::test]
    async fn a_refused_address_moves_on_at_once_and_the_last_error_is_kept() {
        let closed = TcpListener::bind("127.0.0.1:0")
            .await
            .and_then(|listener| listener.local_addr())
            .expect("a free port");
        let listener = TcpListener::bind("127.0.0.1:0").await.expect("a listener");
        let answers = listener.local_addr().expect("its address");
        assert!(first_connected(vec![closed, answers]).await.is_ok());
        let error = first_connected(vec![closed]).await.expect_err("a refusal");
        assert_eq!(error.kind(), io::ErrorKind::ConnectionRefused);
        assert!(first_connected(Vec::new()).await.is_err());
    }
}
