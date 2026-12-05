import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';

/// Asks for ad consent (Google's UMP form, shown only where the law needs
/// it), starts the Mobile Ads SDK, and says whether banners may be shown.
class AdsController extends ChangeNotifier {
  AdsController({this.enabled = AdConfig.adsEnabled});

  final bool enabled;
  bool _canRequestAds = false;
  bool _sdkStarted = false;
  bool privacyOptionsRequired = false;

  bool get canShowAds =>
      enabled && AdConfig.supported && _canRequestAds && _sdkStarted;

  Future<void> start() async {
    if (!enabled || !AdConfig.supported) return;
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
        done.complete();
      },
      (_) => done.complete(), // offline etc.: fall back to the saved consent
    );
    await done.future;
    privacyOptionsRequired =
        await ConsentInformation.instance
            .getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
    if (_canRequestAds) await _startSdk();
    notifyListeners();
  }

  Future<void> _startSdk() async {
    if (_sdkStarted) return;
    // The app is for adults (18+), so no child or teen treatment; family-safe ads.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(maxAdContentRating: MaxAdContentRating.pg),
    );
    await MobileAds.instance.initialize();
    _sdkStarted = true;
  }

  /// "Ad privacy choices" in Settings, required where the consent form applies.
  Future<void> showPrivacyOptions() async {
    await ConsentForm.showPrivacyOptionsForm((_) {});
    _canRequestAds = await ConsentInformation.instance.canRequestAds();
    if (_canRequestAds) await _startSdk();
    notifyListeners();
  }
}
