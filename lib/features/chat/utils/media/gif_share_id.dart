import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/utils/media/klipy_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/tenor_utils.dart';

String gifShareId(GifPickerGif gif) {
  final String slug = gif.slug.trim();
  if (slug.isNotEmpty) {
    return slug;
  }
  return switch (gif.provider) {
    GifProviderKind.klipy => extractKlipySlug(gif.url) ?? gif.id,
    GifProviderKind.tenor => extractTenorSlugId(gif.url) ?? gif.id,
  };
}
