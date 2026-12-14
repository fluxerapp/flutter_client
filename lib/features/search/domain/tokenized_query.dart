import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/search/domain/chip.dart';
import 'package:fluxer_app/features/search/domain/query_token.dart';

@immutable
class TokenizedSearchQuery {
  const TokenizedSearchQuery({
    required this.tokens,
    required this.content,
    required this.exactPhrases,
    required this.chips,
  });

  final List<SearchQueryToken> tokens;
  final String content;
  final List<String> exactPhrases;
  final List<SearchChip> chips;
}
