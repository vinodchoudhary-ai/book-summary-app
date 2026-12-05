import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import 'ad_config.dart';

/// Bottom banner, at most 8% of the screen height. It sits in its own
/// strip below the content, never on top of reading text. Shows nothing
/// for ad-free users, before consent, or when no ad loads.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _ad;
  bool _loaded = false;
  bool _failed = false;
  int? _forWidth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeLoad();
  }

  void _maybeLoad() {
    final scope = AppScope.of(context);
    if (!scope.ads.canShowAds || scope.entitlements.adFree) return;
    final size = MediaQuery.sizeOf(context);
    final width = size.width.truncate();
    if (_ad != null && _forWidth == width) return;
    _ad?.dispose();
    _loaded = false;
    _forWidth = width;
    final maxHeight = (size.height * AdConfig.bannerMaxScreenShare).truncate();
    _ad = BannerAd(
      adUnitId: AdConfig.bannerUnitId,
      size: AdSize.getInlineAdaptiveBannerAdSize(
        width,
        maxHeight < 50 ? 50 : maxHeight,
      ),
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => mounted ? setState(() => _loaded = true) : null,
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _ad = null;
              _failed = true;
            });
          }
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([scope.ads, scope.entitlements]),
      builder: (context, _) {
        if (!scope.ads.canShowAds || scope.entitlements.adFree) {
          return const SizedBox.shrink();
        }
        if (_ad == null) {
          if (_failed) return const SizedBox.shrink();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(_maybeLoad);
          });
          return const SizedBox.shrink();
        }
        if (!_loaded) return const SizedBox.shrink();
        final maxHeight =
            MediaQuery.sizeOf(context).height * AdConfig.bannerMaxScreenShare;
        return ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: SafeArea(
            top: false,
            child: SizedBox(
              width: double.infinity,
              height: maxHeight < 50 ? 50 : maxHeight,
              child: Center(child: AdWidget(ad: _ad!)),
            ),
          ),
        );
      },
    );
  }
}

/// Puts the ad banner in its own strip under a screen's bottom bar.
class WithAdBanner extends StatelessWidget {
  const WithAdBanner({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [?child, const AdBanner()],
  );
}
