import 'package:fluxer_app/features/search/domain/content_filter.dart';

class SearchChipFilters {
  const SearchChipFilters({
    this.authorIds = const <String>[],
    this.mentionIds = const <String>[],
    this.channelIds = const <String>[],
    this.contentTypes = const <MessageSearchContentFilter>{},
    this.pinned,
    this.authorTypes = const <String>[],
    this.linkHostname,
    this.fileName,
    this.fileExtension,
    this.dates = const <(String, String)>[],
  });

  final List<String> authorIds;
  final List<String> mentionIds;
  final List<String> channelIds;
  final Set<MessageSearchContentFilter> contentTypes;
  final bool? pinned;
  final List<String> authorTypes;
  final String? linkHostname;
  final String? fileName;
  final String? fileExtension;
  final List<(String, String)> dates;

  bool get isEmpty =>
      authorIds.isEmpty &&
      mentionIds.isEmpty &&
      channelIds.isEmpty &&
      contentTypes.isEmpty &&
      pinned == null &&
      authorTypes.isEmpty &&
      (linkHostname == null || linkHostname!.trim().isEmpty) &&
      (fileName == null || fileName!.trim().isEmpty) &&
      (fileExtension == null || fileExtension!.trim().isEmpty) &&
      dates.every(((String, String) date) => date.$2.trim().isEmpty);
}
