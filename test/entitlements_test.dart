import 'dart:async';

import 'package:book_worm/ads/ad_config.dart';
import 'package:book_worm/billing/billing_config.dart';
import 'package:book_worm/billing/entitlements.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeStore implements StoreGateway {
  final controller = StreamController<List<PurchaseDetails>>.broadcast();
  List<PurchaseDetails> active = [];
  bool online = true;
  final completed = <String>[];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<ProductDetailsResponse> queryProducts(Set<String> ids) async =>
      ProductDetailsResponse(
        productDetails: [
          ProductDetails(
            id: AdConfig.removeAdsProductId,
            title: 'Remove ads',
            description: '',
            price: '₹249',
            rawPrice: 249,
            currencyCode: 'INR',
          ),
          ProductDetails(
            id: BillingConfig.yearlyId,
            title: 'Yearly',
            description: '',
            price: '₹999',
            rawPrice: 999,
            currencyCode: 'INR',
          ),
          ProductDetails(
            id: BillingConfig.monthlyId,
            title: 'Monthly',
            description: '',
            price: '₹149',
            rawPrice: 149,
            currencyCode: 'INR',
          ),
        ],
        notFoundIDs: [],
      );
  @override
  Future<bool> buy(ProductDetails product) async {
    controller.add([purchase(product.id, PurchaseStatus.purchased)]);
    return true;
  }

  @override
  Future<void> restore() async {
    if (!online) throw Exception('offline');
    if (active.isNotEmpty) controller.add(active);
  }

  @override
  Future<void> complete(PurchaseDetails purchase) async =>
      completed.add(purchase.productID);
}

PurchaseDetails purchase(String id, PurchaseStatus status) => PurchaseDetails(
  productID: id,
  verificationData: PurchaseVerificationData(
    localVerificationData: '',
    serverVerificationData: 'token',
    source: 'test',
  ),
  transactionDate: null,
  status: status,
)..pendingCompletePurchase = true;

void main() {
  late SharedPreferences prefs;
  late FakeStore store;
  var now = DateTime(2026, 12, 5);

  Future<Entitlements> started() async {
    final e = Entitlements(
      enabled: true,
      store: store,
      prefs: prefs,
      clock: () => now,
    );
    await e.start();
    await e.refresh(settle: Duration.zero);
    return e;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    store = FakeStore();
    now = DateTime(2026, 12, 5);
  });

  test('switched off: everything unlocked', () {
    final e = Entitlements.disabled();
    expect(e.isPremium, isTrue);
    expect(e.canRead(bookIsFree: false, ideaIndex: 9), isTrue);
  });

  test('free user gets free books and a preview of the rest', () async {
    final e = await started();
    expect(e.isPremium, isFalse);
    expect(e.plans.first.id, BillingConfig.monthlyId); // cheapest first
    expect(e.canRead(bookIsFree: true, ideaIndex: 9), isTrue);
    expect(e.canRead(bookIsFree: false, ideaIndex: 0), isTrue);
    expect(
      e.canRead(bookIsFree: false, ideaIndex: BillingConfig.freePreviewIdeas),
      isFalse,
    );
  });

  test('buying unlocks and completes the purchase', () async {
    final e = await started();
    await e.buy(e.products.last);
    await Future<void>.delayed(Duration.zero);
    expect(e.isPremium, isTrue);
    expect(e.activeProduct, BillingConfig.yearlyId);
    expect(store.completed, [BillingConfig.yearlyId]);
  });

  test('expired subscription is switched off on the next check', () async {
    store.active = [purchase(BillingConfig.monthlyId, PurchaseStatus.restored)];
    final e = await started();
    expect(e.isPremium, isTrue);
    store.active = [];
    await e.refresh(settle: Duration.zero);
    expect(e.isPremium, isFalse);
  });

  test('offline keeps Premium for the grace period only', () async {
    store.active = [purchase(BillingConfig.monthlyId, PurchaseStatus.restored)];
    final e = await started();
    store.online = false;
    now = now.add(const Duration(days: 3));
    await e.refresh(settle: Duration.zero);
    expect(e.isPremium, isTrue);
    now = now.add(const Duration(days: 10));
    expect(e.isPremium, isFalse);
  });

  test(
    'ads only: remove-ads purchase makes the app ad-free for good',
    () async {
      final e = Entitlements(
        enabled: false,
        removeAdsEnabled: true,
        store: store,
        prefs: prefs,
        clock: () => now,
      );
      await e.start();
      expect(e.isPremium, isTrue); // no subscriptions: every book unlocked
      expect(e.adFree, isFalse);
      expect(e.plans, isEmpty);
      await e.buy(e.removeAdsProduct!);
      await Future<void>.delayed(Duration.zero);
      expect(e.adFree, isTrue);
      expect(store.completed, [AdConfig.removeAdsProductId]);
      await e.refresh(settle: Duration.zero); // nothing restored: still ad-free
      expect(e.adFree, isTrue);
    },
  );
}
