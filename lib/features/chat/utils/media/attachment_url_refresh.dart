import 'package:fluxer_app/features/chat/utils/media/attachment_url_signature.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const Duration kAttachmentUrlRefreshMargin = Duration(hours: 1);
const int _kRefreshBatchSize = 50;

const String _kAttachmentPathSegment = '/attachments/';
const String _kDataPackageUseCase = 'dp';
const String _kDataPackageExpiry = '0';
final RegExp _kWindowHexPattern = RegExp(r'^[0-9a-f]{8}$');
final RegExp _kMacHexPattern = RegExp(r'^[0-9a-f]{64}$');
final RegExp _kDigitsPattern = RegExp(r'^[0-9]+$');

DateTime? readAttachmentUrlExpiry(String url) {
  final Map<String, List<String>> fields = _signatureFields(url);
  final List<String> ex = fields['ex'] ?? const <String>[];
  final List<String> issued = fields['is'] ?? const <String>[];
  final List<String> mac = fields['hm'] ?? const <String>[];
  final List<String> useCase = fields['uc'] ?? const <String>[];
  if (ex.length != 1 ||
      issued.length != 1 ||
      mac.length != 1 ||
      useCase.length > 1) {
    return null;
  }
  if (!_kWindowHexPattern.hasMatch(issued.single) ||
      !_kMacHexPattern.hasMatch(mac.single)) {
    return null;
  }
  if (useCase.length == 1) {
    if (useCase.single != _kDataPackageUseCase ||
        ex.single != _kDataPackageExpiry) {
      return null;
    }
    return DateTime.utc(9999);
  }
  if (!_kWindowHexPattern.hasMatch(ex.single)) {
    return null;
  }
  return DateTime.fromMillisecondsSinceEpoch(
    int.parse(ex.single, radix: 16) * 1000,
    isUtc: true,
  );
}

bool attachmentUrlNeedsRefresh(String url, DateTime now) {
  final DateTime? expiry = readAttachmentUrlExpiry(url);
  if (expiry == null) {
    return true;
  }
  return !expiry.isAfter(now.add(kAttachmentUrlRefreshMargin));
}

bool attachmentUrlMayNeedRefresh(String url, DateTime now) =>
    url.contains(_kAttachmentPathSegment) &&
    attachmentUrlNeedsRefresh(url, now);

bool isAttachmentCdnUrl(String url, String mediaEndpoint) {
  if (!url.contains(_kAttachmentPathSegment)) {
    return false;
  }
  final Uri? endpoint = Uri.tryParse(mediaEndpoint);
  final Uri? parsed = Uri.tryParse(url);
  if (endpoint == null ||
      parsed == null ||
      !endpoint.hasScheme ||
      endpoint.host.isEmpty ||
      parsed.userInfo.isNotEmpty ||
      parsed.scheme != endpoint.scheme ||
      parsed.host != endpoint.host ||
      parsed.port != endpoint.port) {
    return false;
  }
  final String basePath =
      endpoint.path.length > 1 && endpoint.path.endsWith('/')
      ? endpoint.path.substring(0, endpoint.path.length - 1)
      : endpoint.path;
  final String prefix = basePath.isEmpty || basePath == '/'
      ? _kAttachmentPathSegment
      : '$basePath$_kAttachmentPathSegment';
  if (!parsed.path.startsWith(prefix)) {
    return false;
  }
  final List<String> segments = parsed.path.substring(prefix.length).split('/');
  if (segments.length < 3) {
    return false;
  }
  return _kDigitsPattern.hasMatch(segments[0]) &&
      _kDigitsPattern.hasMatch(segments[1]) &&
      segments.skip(2).every((String segment) => segment.isNotEmpty);
}

Future<String> refreshAttachmentUrl({
  required sdk.MessagesApi api,
  required String url,
  required String mediaEndpoint,
  DateTime? now,
}) async {
  if (!isAttachmentCdnUrl(url, mediaEndpoint) ||
      !attachmentUrlNeedsRefresh(url, now ?? DateTime.now())) {
    return url;
  }
  final Map<String, String> refreshed = await refreshAttachmentUrls(
    api: api,
    urls: <String>[url],
  );
  return refreshed[url] ?? url;
}

Future<Map<String, String>> refreshAttachmentUrls({
  required sdk.MessagesApi api,
  required Iterable<String> urls,
}) async {
  final Map<String, String> unsignedByUrl = <String, String>{
    for (final String url in urls) url: stripAttachmentSignature(url),
  };
  final List<String> unsigned = unsignedByUrl.values.toSet().toList();
  final Map<String, String> refreshedByUnsigned = <String, String>{};
  for (int start = 0; start < unsigned.length; start += _kRefreshBatchSize) {
    final int end = start + _kRefreshBatchSize < unsigned.length
        ? start + _kRefreshBatchSize
        : unsigned.length;
    try {
      final sdk.RefreshAttachmentUrlsResponse response = await api
          .refreshAttachmentUrls(
            body: sdk.RefreshAttachmentUrlsRequest(
              attachmentUrls: unsigned.sublist(start, end),
            ),
          );
      for (final sdk.RefreshedAttachmentUrl entry in response.refreshedUrls) {
        if (readAttachmentUrlExpiry(entry.refreshed) != null) {
          refreshedByUnsigned[entry.original] = entry.refreshed;
        }
      }
    } on Object {
      break;
    }
  }
  return <String, String>{
    for (final MapEntry<String, String> entry in unsignedByUrl.entries)
      if (refreshedByUnsigned[entry.value] case final String refreshed)
        entry.key: refreshed,
  };
}

Map<String, List<String>> _signatureFields(String url) {
  final int fragmentIndex = url.indexOf('#');
  final String head = fragmentIndex < 0 ? url : url.substring(0, fragmentIndex);
  final int queryIndex = head.indexOf('?');
  final Map<String, List<String>> found = <String, List<String>>{};
  if (queryIndex < 0) {
    return found;
  }
  for (final String field in head.substring(queryIndex + 1).split('&')) {
    if (field.isEmpty) {
      continue;
    }
    final int separator = field.indexOf('=');
    final String rawName = separator < 0
        ? field
        : field.substring(0, separator);
    final String name = formDecodeQueryName(rawName);
    if (name != 'ex' && name != 'is' && name != 'hm' && name != 'uc') {
      continue;
    }
    final String value = separator < 0 ? '' : field.substring(separator + 1);
    (found[name] ??= <String>[]).add(value);
  }
  return found;
}
