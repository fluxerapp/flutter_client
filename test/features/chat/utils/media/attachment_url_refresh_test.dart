import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/media/attachment_url_refresh.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const String _kMedia = 'https://media.example.com';
const String _kMac =
    '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
final DateTime _now = DateTime.utc(2026, 12, 14, 12);

String _hex(DateTime time) =>
    (time.millisecondsSinceEpoch ~/ 1000).toRadixString(16).padLeft(8, '0');

String _signed(String base, DateTime expiry) =>
    '$base?ex=${_hex(expiry)}&is=6a000000&hm=$_kMac';

class _FakeMessagesApi implements sdk.MessagesApi {
  _FakeMessagesApi(this.respond);

  final String Function(String original) respond;
  final List<List<String>> requests = <List<String>>[];

  @override
  Future<sdk.RefreshAttachmentUrlsResponse> refreshAttachmentUrls({
    required sdk.RefreshAttachmentUrlsRequest body,
  }) async {
    requests.add(body.attachmentUrls);
    return sdk.RefreshAttachmentUrlsResponse(
      refreshedUrls: <sdk.RefreshedAttachmentUrl>[
        for (final String url in body.attachmentUrls)
          sdk.RefreshedAttachmentUrl(original: url, refreshed: respond(url)),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const String base = '$_kMedia/attachments/111/222/cat.png';

  test('reads the signature expiry', () {
    final DateTime expiry = DateTime.utc(2026, 12, 20);
    expect(readAttachmentUrlExpiry(_signed(base, expiry)), expiry);
    expect(readAttachmentUrlExpiry(base), isNull);
    expect(readAttachmentUrlExpiry('$base?ex=zz&is=6a000000&hm=$_kMac'), null);
  });

  test('flags URLs that expire within the margin', () {
    expect(
      attachmentUrlMayNeedRefresh(
        _signed(base, _now.add(const Duration(minutes: 30))),
        _now,
      ),
      isTrue,
    );
    expect(
      attachmentUrlMayNeedRefresh(
        _signed(base, _now.add(const Duration(days: 1))),
        _now,
      ),
      isFalse,
    );
    expect(attachmentUrlMayNeedRefresh(base, _now), isTrue);
    expect(
      attachmentUrlMayNeedRefresh('https://other.example/cat.png', _now),
      isFalse,
    );
  });

  test('only treats our attachment paths as attachment URLs', () {
    expect(isAttachmentCdnUrl(base, _kMedia), isTrue);
    expect(
      isAttachmentCdnUrl('https://evil.example/attachments/1/2/a.png', _kMedia),
      isFalse,
    );
    expect(
      isAttachmentCdnUrl('$_kMedia/attachments/abc/2/a.png', _kMedia),
      isFalse,
    );
  });

  test('refreshes an expired attachment URL', () async {
    final String fresh = _signed(base, _now.add(const Duration(days: 1)));
    final _FakeMessagesApi api = _FakeMessagesApi((_) => fresh);
    final String result = await refreshAttachmentUrl(
      api: api,
      url: _signed(base, _now.subtract(const Duration(hours: 1))),
      mediaEndpoint: _kMedia,
      now: _now,
    );
    expect(result, fresh);
    expect(api.requests, <List<String>>[
      <String>[base],
    ]);
  });

  test('keeps fresh and foreign URLs without a request', () async {
    final _FakeMessagesApi api = _FakeMessagesApi((String url) => url);
    final String fresh = _signed(base, _now.add(const Duration(days: 1)));
    expect(
      await refreshAttachmentUrl(
        api: api,
        url: fresh,
        mediaEndpoint: _kMedia,
        now: _now,
      ),
      fresh,
    );
    expect(
      await refreshAttachmentUrl(
        api: api,
        url: 'https://other.example/attachments/1/2/a.png',
        mediaEndpoint: _kMedia,
        now: _now,
      ),
      'https://other.example/attachments/1/2/a.png',
    );
    expect(api.requests, isEmpty);
  });

  test('falls back to the original URL when the refresh is unsigned', () async {
    final _FakeMessagesApi api = _FakeMessagesApi((String url) => url);
    final String expired = _signed(
      base,
      _now.subtract(const Duration(hours: 1)),
    );
    expect(
      await refreshAttachmentUrl(
        api: api,
        url: expired,
        mediaEndpoint: _kMedia,
        now: _now,
      ),
      expired,
    );
  });
}
