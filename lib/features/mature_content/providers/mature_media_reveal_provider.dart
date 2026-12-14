import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mature_media_reveal_provider.g.dart';

const String _kAttachmentSignatureParam = 'hm';

String matureMediaRevealKey(String url) {
  final Uri? uri = Uri.tryParse(url);
  final bool isSigned =
      uri?.queryParameters.containsKey(_kAttachmentSignatureParam) ?? false;
  return isSigned ? url.split('?').first : url;
}

bool watchMatureMediaRevealed(WidgetRef ref, String mediaUrl) {
  final String key = matureMediaRevealKey(mediaUrl);
  return ref.watch(
    revealedMatureMediaProvider.select(
      (Set<String> keys) => keys.contains(key),
    ),
  );
}

@Riverpod(keepAlive: true)
class RevealedMatureMedia extends _$RevealedMatureMedia {
  @override
  Set<String> build() {
    ref.watch(currentUserIdProvider);
    return const <String>{};
  }

  void reveal(String mediaUrl) {
    final String key = matureMediaRevealKey(mediaUrl);
    if (!state.contains(key)) {
      state = <String>{...state, key};
    }
  }
}
