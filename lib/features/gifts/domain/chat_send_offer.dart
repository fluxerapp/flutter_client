import 'package:fluxer_dart/export.dart';

class GiftChatSendOffer {
  const GiftChatSendOffer({
    required this.codes,
    required this.durationType,
    required this.durationQuantity,
  });

  factory GiftChatSendOffer.fromJson(Map<String, Object?> json) {
    final Object? codes = json['codes'];
    return GiftChatSendOffer(
      codes: codes is List ? codes.whereType<String>().toList() : const [],
      durationType: GiftCodeDurationTypeSchema.fromJson(
        json['duration_type'] as String? ?? '',
      ),
      durationQuantity: (json['duration_quantity'] as num?)?.toInt() ?? 0,
    );
  }

  final List<String> codes;
  final GiftCodeDurationTypeSchema durationType;
  final int durationQuantity;

  Map<String, Object?> toJson() => <String, Object?>{
    'codes': codes,
    'duration_type': durationType.json,
    'duration_quantity': durationQuantity,
  };
}
