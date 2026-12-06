import 'package:flutter/semantics.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'semantics_enabled_provider.g.dart';

@Riverpod(keepAlive: true)
class SemanticsEnabled extends _$SemanticsEnabled {
  @override
  bool build() {
    final SemanticsBinding binding = SemanticsBinding.instance;
    void sync() => state = binding.semanticsEnabled;
    binding.addSemanticsEnabledListener(sync);
    ref.onDispose(() => binding.removeSemanticsEnabledListener(sync));
    return binding.semanticsEnabled;
  }
}
