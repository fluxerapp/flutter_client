import 'package:fluxer_dart/export.dart';

enum GiftLinkExpiry {
  keep(null),
  never(null),
  oneHour(GiftLinkExpiresInSchema.value3600),
  oneDay(GiftLinkExpiresInSchema.value86400),
  sevenDays(GiftLinkExpiresInSchema.value604800),
  thirtyDays(GiftLinkExpiresInSchema.value2592000);

  const GiftLinkExpiry(this.expiresIn);

  final GiftLinkExpiresInSchema? expiresIn;

  static const List<GiftLinkExpiry> choices = <GiftLinkExpiry>[
    never,
    oneHour,
    oneDay,
    sevenDays,
    thirtyDays,
  ];
}
