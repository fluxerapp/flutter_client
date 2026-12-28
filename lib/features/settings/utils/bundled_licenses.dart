import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

typedef BundledLicense = ({List<String> packages, String asset});

List<BundledLicense> bundledLicenses(TargetPlatform platform) {
  final bool apple =
      platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;
  final bool ios = platform == TargetPlatform.iOS;
  final bool linux = platform == TargetPlatform.linux;
  final bool windows = platform == TargetPlatform.windows;
  return <BundledLicense>[
    (packages: <String>['IBM Plex'], asset: 'assets/licenses/ibm-plex.txt'),
    (
      packages: <String>['Radio Canada Big'],
      asset: 'assets/licenses/radio-canada-big.txt',
    ),
    (packages: <String>['Twemoji'], asset: 'assets/licenses/twemoji.txt'),
    (
      packages: <String>['Hero Patterns'],
      asset: 'assets/licenses/hero-patterns.txt',
    ),
    (packages: <String>['oneko.js'], asset: 'assets/licenses/oneko.txt'),
    (
      packages: <String>['Elevator Music 2'],
      asset: 'assets/licenses/elevator-music-2.txt',
    ),
    (
      packages: <String>['serde', 'serde_json', 'itoa', 'memchr', 'zmij'],
      asset: 'assets/licenses/serde.txt',
    ),
    (packages: <String>['WebRTC'], asset: 'assets/licenses/webrtc.txt'),
    (packages: <String>['RNNoise'], asset: 'assets/licenses/rnnoise.txt'),
    (packages: <String>['SpeexDSP'], asset: 'assets/licenses/speexdsp.txt'),
    (
      packages: <String>['Unicode Character Database'],
      asset: 'assets/licenses/unicode.txt',
    ),
    if (apple) ...<BundledLicense>[
      (packages: <String>['libmpv'], asset: 'assets/licenses/libmpv.txt'),
      (
        packages: <String>['Swift Collections'],
        asset: 'assets/licenses/swift-collections.txt',
      ),
    ],
    if (linux) ...<BundledLicense>[
      (
        packages: <String>['WPE WebKit'],
        asset: 'assets/licenses/linux-wpewebkit.txt',
      ),
      (
        packages: <String>['libmpv', 'FFmpeg', 'libplacebo', 'dav1d'],
        asset: 'assets/licenses/linux-libmpv.txt',
      ),
      (
        packages: <String>['GStreamer', 'Ubuntu libraries'],
        asset: 'assets/licenses/linux-ubuntu.txt',
      ),
    ],
    if (linux || windows)
      (packages: <String>['OpenH264'], asset: 'assets/licenses/openh264.txt'),
    if (windows)
      (
        packages: <String>['libmpv', 'FFmpeg', 'ANGLE'],
        asset: 'assets/licenses/windows-libmpv.txt',
      ),
    if (platform == TargetPlatform.android)
      (
        packages: <String>['libmpv', 'FFmpeg'],
        asset: 'assets/licenses/android-libmpv.txt',
      ),
    if (ios) ...<BundledLicense>[
      (
        packages: <String>['CryptoSwift'],
        asset: 'assets/licenses/cryptoswift.txt',
      ),
      (packages: <String>['KSCrash'], asset: 'assets/licenses/kscrash.txt'),
      (packages: <String>['Measure'], asset: 'assets/licenses/measure.txt'),
      (
        packages: <String>['Jitsi broadcast extension'],
        asset: 'assets/licenses/jitsi-broadcast-extension.txt',
      ),
    ],
  ];
}

void registerBundledLicenses() {
  LicenseRegistry.addLicense(() async* {
    for (final BundledLicense license in bundledLicenses(
      defaultTargetPlatform,
    )) {
      yield LicenseEntryWithLineBreaks(
        license.packages,
        await rootBundle.loadString(license.asset),
      );
    }
  });
}
