import 'package:flutter_riverpod/flutter_riverpod.dart';

final NotifierProvider<FavoritesPickerRequest, int>
favoritesPickerRequestProvider = NotifierProvider<FavoritesPickerRequest, int>(
  FavoritesPickerRequest.new,
);

class FavoritesPickerRequest extends Notifier<int> {
  @override
  int build() => 0;

  void request() => state++;
}
