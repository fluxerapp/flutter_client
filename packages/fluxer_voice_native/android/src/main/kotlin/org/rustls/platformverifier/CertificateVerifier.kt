package org.rustls.platformverifier

import android.content.Context
import android.net.http.X509TrustManagerExtensions
import java.io.ByteArrayInputStream
import java.security.KeyStore
import java.security.cert.CertPathValidatorException
import java.security.cert.CertificateException
import java.security.cert.CertificateExpiredException
import java.security.cert.CertificateFactory
import java.security.cert.CertificateNotYetValidException
import java.security.cert.X509Certificate
import java.util.Date
import javax.net.ssl.TrustManagerFactory
import javax.net.ssl.X509TrustManager

internal enum class StatusCode(
    val value: Int,
) {
    OK(0),
    UNAVAILABLE(1),
    EXPIRED(2),
    UNKNOWN_CERTIFICATE(3),
    REVOKED(4),
    INVALID_ENCODING(5),
    INVALID_EXTENSION(6),
}

internal class VerificationResult(
    status: StatusCode,
    @JvmField val message: String? = null,
) {
    @JvmField val code: Int = status.value
}

internal object CertificateVerifier {
    private val trustManager: X509TrustManagerExtensions? by lazy {
        val factory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm())
        factory.init(null as KeyStore?)
        factory.trustManagers
            .filterIsInstance<X509TrustManager>()
            .firstOrNull()
            ?.let(::X509TrustManagerExtensions)
    }

    @JvmStatic
    @Suppress("UNUSED_PARAMETER")
    fun verifyCertificateChain(
        context: Context,
        serverName: String,
        authMethod: String,
        allowedUsages: Array<String>,
        ocspResponse: ByteArray?,
        time: Long,
        chain: Array<ByteArray>,
    ): VerificationResult {
        val certificates =
            try {
                val factory = CertificateFactory.getInstance("X.509")
                chain.map { factory.generateCertificate(ByteArrayInputStream(it)) as X509Certificate }
            } catch (_: CertificateException) {
                return VerificationResult(StatusCode.INVALID_ENCODING)
            }
        val leaf = certificates.firstOrNull() ?: return VerificationResult(StatusCode.INVALID_ENCODING)
        val usages = leaf.extendedKeyUsage
        if (usages != null && allowedUsages.none(usages::contains)) {
            return VerificationResult(StatusCode.INVALID_EXTENSION)
        }
        val manager = trustManager ?: return VerificationResult(StatusCode.UNAVAILABLE)
        return try {
            leaf.checkValidity(Date(time))
            manager.checkServerTrusted(certificates.toTypedArray(), authMethod, serverName)
            VerificationResult(StatusCode.OK)
        } catch (error: CertificateExpiredException) {
            VerificationResult(StatusCode.EXPIRED, error.message)
        } catch (error: CertificateNotYetValidException) {
            VerificationResult(StatusCode.EXPIRED, error.message)
        } catch (error: CertificateException) {
            VerificationResult(statusOf(error), error.toString())
        }
    }

    private fun statusOf(error: CertificateException): StatusCode {
        val revoked =
            generateSequence<Throwable>(error) { it.cause }
                .filterIsInstance<CertPathValidatorException>()
                .any { it.reason == CertPathValidatorException.BasicReason.REVOKED }
        return if (revoked) StatusCode.REVOKED else StatusCode.UNKNOWN_CERTIFICATE
    }
}
