import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/core/media/media_cache.dart';

class FakeMediaCache implements MediaCache {
  FakeMediaCache({this.bytes = 0, this.failsToClear = false});

  int bytes;
  final bool failsToClear;
  int clears = 0;
  final List<DiskImageCacheLimits> applied = <DiskImageCacheLimits>[];

  @override
  Future<int> size() async => bytes;

  @override
  Future<void> clear() async {
    clears++;
    if (failsToClear) {
      throw StateError('clear failed');
    }
    bytes = 0;
  }

  @override
  Future<void> applyLimits(DiskImageCacheLimits limits) async =>
      applied.add(limits);
}
