import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_dart/export.dart';

final FutureProvider<List<RtcRegionResponse>> voiceRtcRegionsProvider =
    FutureProvider.autoDispose<List<RtcRegionResponse>>((Ref ref) async {
      final FluxerDatabase database = ref.watch(fluxerDatabaseProvider);
      final List<RtcRegionsTableData> rows = await database
          .select(database.rtcRegionsTable)
          .get();
      final List<RtcRegionResponse> regions = <RtcRegionResponse>[];
      for (final RtcRegionsTableData row in rows) {
        try {
          final Object? decoded = jsonDecode(row.data);
          if (decoded is Map<String, Object?>) {
            regions.add(RtcRegionResponse.fromJson(decoded));
          }
        } on FormatException {
          continue;
        }
      }
      return regions;
    });
