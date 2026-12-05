import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// Ad settings. The ids below are Google's public TEST ids, which show
/// "Test Ad" banners and earn nothing. Before release, build with the real
/// ids from your AdMob account:
///   flutter build appbundle --dart-define=ADMOB_BANNER_ANDROID=ca-app-pub-xxx/yyy
/// and put the real AdMob APP ids in AndroidManifest.xml and Info.plist.
class AdConfig {
  /// Master switch for ads.
  static const adsEnabled = bool.fromEnvironment('ADS', defaultValue: true);

  /// The banner may use at most this share of the screen height.
  static const bannerMaxScreenShare = 0.08;

  /// One-time "Remove ads" purchase. Its price is set in Play Console and
  /// App Store Connect, so it can be changed without a new app version.
  static const removeAdsProductId = 'remove_ads';

  static const _androidBanner = String.fromEnvironment(
    'ADMOB_BANNER_ANDROID',
    defaultValue: 'ca-app-pub-3940256099942544/9214589741',
  );
  static const _iosBanner = String.fromEnvironment(
    'ADMOB_BANNER_IOS',
    defaultValue: 'ca-app-pub-3940256099942544/2435281174',
  );

  static bool get supported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static String get bannerUnitId =>
      Platform.isIOS ? _iosBanner : _androidBanner;
}
