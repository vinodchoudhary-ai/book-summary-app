// ignore_for_file: prefer_initializing_formals

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ads/ad_config.dart';
import 'billing_config.dart';

/// Thin wrapper over the store plugin so the logic can be tested.
abstract class StoreGateway {
  Stream<List<PurchaseDetails>> get purchaseStream;
  Future<bool> isAvailable();
  Future<ProductDetailsResponse> queryProducts(Set<String> ids);
  Future<bool> buy(ProductDetails product);
  Future<void> restore();
  Future<void> complete(PurchaseDetails purchase);
}

class PluginStoreGateway implements StoreGateway {
  final InAppPurchase _iap = InAppPurchase.instance;
  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;
  @override
  Future<bool> isAvailable() => _iap.isAvailable();
  @override
  Future<ProductDetailsResponse> queryProducts(Set<String> ids) =>
      _iap.queryProductDetails(ids);
  @override
  Future<bool> buy(ProductDetails product) => _iap.buyNonConsumable(
    purchaseParam: PurchaseParam(productDetails: product),
  );
  @override
  Future<void> restore() => _iap.restorePurchases();
  @override
  Future<void> complete(PurchaseDetails purchase) =>
      _iap.completePurchase(purchase);
}

/// Checks a purchase before unlocking. The default trusts the store's
/// on-device result. Before scaling up, replace it with a call to our own
/// server that checks the token with Google Play / Apple (see README).
typedef PurchaseVerifier = Future<bool> Function(PurchaseDetails purchase);

Future<bool> trustStore(PurchaseDetails purchase) async => true;

/// Knows whether the user has Premium.
class Entitlements extends ChangeNotifier {
  Entitlements({
    required this.enabled,
    this.removeAdsEnabled = false,
    StoreGateway? store,
    SharedPreferences? prefs,
    PurchaseVerifier verifier = trustStore,
    DateTime Function()? clock,
  }) : _store = store,
       _prefs = prefs,
       _verify = verifier,
       _clock = clock ?? DateTime.now;

  /// Everything unlocked, no store calls (subscriptions switched off).
  Entitlements.disabled() : this(enabled: false);

  /// Subscriptions on? While false every book is unlocked.
  final bool enabled;

  /// Offer the one-time "Remove ads" purchase?
  final bool removeAdsEnabled;
  final StoreGateway? _store;
  final SharedPreferences? _prefs;
  final PurchaseVerifier _verify;
  final DateTime Function() _clock;
  StreamSubscription<List<PurchaseDetails>>? _sub;

  List<ProductDetails> products = [];
  bool storeAvailable = false;
  bool busy = false;
  String? lastError;
  bool _seenActivePurchase = false;

  static const _kPremium = 'premium.active';
  static const _kChecked = 'premium.checkedAt';
  static const _kProduct = 'premium.product';
  static const _kAdFree = 'ads.removed';

  /// No ads: bought "Remove ads", or has a Premium subscription.
  bool get adFree =>
      (_prefs?.getBool(_kAdFree) ?? false) || (enabled && isPremium);

  ProductDetails? get removeAdsProduct =>
      products.where((p) => p.id == AdConfig.removeAdsProductId).firstOrNull;

  /// Subscription plans only (not the remove-ads purchase).
  List<ProductDetails> get plans => !enabled
      ? const []
      : products.where((p) => BillingConfig.productIds.contains(p.id)).toList();

  Set<String> get _ids => {
    if (enabled) ...BillingConfig.productIds,
    if (removeAdsEnabled) AdConfig.removeAdsProductId,
  };

  bool get isPremium {
    if (!enabled) return true;
    if (!(_prefs?.getBool(_kPremium) ?? false)) return false;
    final checked = _prefs?.getString(_kChecked);
    if (checked == null) return false;
    return _clock().difference(DateTime.parse(checked)) <=
        BillingConfig.offlineGrace;
  }

  String? get activeProduct => _prefs?.getString(_kProduct);

  /// Can the user open this part of a book?
  bool canRead({required bool bookIsFree, required int ideaIndex}) =>
      isPremium || bookIsFree || ideaIndex < BillingConfig.freePreviewIdeas;

  Future<void> start() async {
    if (!enabled && !removeAdsEnabled) return;
    final store = _store!;
    _sub = store.purchaseStream.listen(
      _onPurchases,
      onError: (Object e) {
        lastError = '$e';
        notifyListeners();
      },
    );
    storeAvailable = await store.isAvailable();
    if (!storeAvailable) {
      notifyListeners();
      return;
    }
    final resp = await store.queryProducts(_ids);
    products = resp.productDetails
      ..sort((a, b) => a.rawPrice.compareTo(b.rawPrice));
    await refresh();
  }

  /// Re-checks the subscription with the store. If the store answers and
  /// reports no active subscription, Premium is switched off.
  Future<void> refresh({Duration settle = const Duration(seconds: 3)}) async {
    if ((!enabled && !removeAdsEnabled) || !storeAvailable) return;
    _seenActivePurchase = false;
    try {
      await _store!.restore();
      await Future<void>.delayed(settle);
      if (enabled && !_seenActivePurchase) await _setPremium(false);
    } catch (e) {
      // Offline or store error: keep the cached state until the grace ends.
      lastError = '$e';
      notifyListeners();
    }
  }

  Future<void> buy(ProductDetails product) async {
    busy = true;
    lastError = null;
    notifyListeners();
    try {
      await _store!.buy(product);
    } catch (e) {
      busy = false;
      lastError = '$e';
      notifyListeners();
    }
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final p in purchases) {
      if (!_ids.contains(p.productID)) continue;
      final isRemoveAds = p.productID == AdConfig.removeAdsProductId;
      switch (p.status) {
        case PurchaseStatus.pending:
          busy = true;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          if (await _verify(p)) {
            if (isRemoveAds) {
              await _prefs!.setBool(_kAdFree, true);
            } else {
              _seenActivePurchase = true;
              await _setPremium(true, product: p.productID);
            }
          } else {
            lastError = 'We could not confirm this purchase.';
          }
          busy = false;
        case PurchaseStatus.error:
          lastError = p.error?.message ?? 'Purchase failed.';
          busy = false;
        case PurchaseStatus.canceled:
          busy = false;
      }
      // Must be called, or Google refunds the purchase after 3 days.
      if (p.pendingCompletePurchase) await _store!.complete(p);
    }
    notifyListeners();
  }

  Future<void> _setPremium(bool on, {String? product}) async {
    final p = _prefs!;
    await p.setBool(_kPremium, on);
    await p.setString(_kChecked, _clock().toIso8601String());
    if (product != null) await p.setString(_kProduct, product);
    if (!on) await p.remove(_kProduct);
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
