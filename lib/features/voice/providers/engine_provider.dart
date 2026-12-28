import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'engine_provider.g.dart';

@Riverpod(keepAlive: true)
bool engineSupported(Ref ref) => EngineClient.isSupported;

@Riverpod(keepAlive: true)
Future<EngineClient?> engineClient(Ref ref) => EngineClient.shared();
