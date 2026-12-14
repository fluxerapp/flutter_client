import 'package:fluxer_app/features/search/domain/chip_filters.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/utils/query/parser.dart';

extension SearchChipFiltersMerge on ParsedSearchParams {
  ParsedSearchParams mergeChipFilters({
    String? authorId,
    Set<MessageSearchContentFilter>? contentTypes,
    SearchChipFilters chips = const SearchChipFilters(),
  }) {
    ParsedSearchParams next = this;

    final List<String> mergedAuthors = <String>[
      ...next.authorIds,
      if (authorId != null && authorId.trim().isNotEmpty)
        ...authorId.split(RegExp(r'[\s,]+')).where((String v) => v.isNotEmpty),
      ...chips.authorIds,
    ];
    if (mergedAuthors.isNotEmpty) {
      next = next.copyWith(authorIds: mergedAuthors.toSet().toList());
    }

    final List<String> mergedMentions = <String>[
      ...next.mentions,
      ...chips.mentionIds,
    ];
    if (mergedMentions.isNotEmpty) {
      next = next.copyWith(mentions: mergedMentions.toSet().toList());
    }

    final List<String> mergedChannels = <String>[
      ...next.channelIds,
      ...chips.channelIds,
    ];
    if (mergedChannels.isNotEmpty) {
      next = next.copyWith(channelIds: mergedChannels.toSet().toList());
    }

    final Set<MessageSearchContentFilter> mergedContentTypes =
        <MessageSearchContentFilter>{
          ...next.hasContentFilters,
          ...?contentTypes,
          ...chips.contentTypes,
        };
    if (mergedContentTypes.isNotEmpty) {
      final List<String> mergedHas = <String>[
        ...next.has,
        ...mergedContentTypes.map(
          (MessageSearchContentFilter filter) => filter.hasValue,
        ),
      ];
      next = next.copyWith(has: mergedHas.toSet().toList());
    }

    if (chips.pinned != null) {
      next = next.copyWith(pinned: chips.pinned);
    }

    if (chips.authorTypes.isNotEmpty) {
      next = next.copyWith(
        authorTypes: <String>{
          ...next.authorTypes,
          ...chips.authorTypes,
        }.toList(),
      );
    }

    final String? link = chips.linkHostname?.trim();
    if (link != null && link.isNotEmpty) {
      next = next.copyWith(
        linkHostnames: <String>{...next.linkHostnames, link}.toList(),
      );
    }

    final String? filename = chips.fileName?.trim();
    if (filename != null && filename.isNotEmpty) {
      next = next.copyWith(
        attachmentFilenames: <String>{
          ...next.attachmentFilenames,
          filename,
        }.toList(),
      );
    }

    final String? extension = chips.fileExtension?.trim();
    if (extension != null && extension.isNotEmpty) {
      next = next.copyWith(
        attachmentExtensions: <String>{
          ...next.attachmentExtensions,
          extension,
        }.toList(),
      );
    }

    for (final (String key, String value) in chips.dates) {
      if (value.trim().isNotEmpty) {
        next = applySearchDateFilter(next, key: key, value: value.trim());
      }
    }

    return next;
  }
}
