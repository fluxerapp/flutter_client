import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

Override matureRegionBlurOverride([
  MatureRegionBlur blur = MatureRegionBlur.none,
]) => matureRegionBlurProvider.overrideWith((ref, String channelId) => blur);
