/// Subscription settings. Prices are NOT set here: they come from
/// Google Play Console and App Store Connect, so the app always shows the
/// store's own price in the user's currency.
class BillingConfig {
  /// Master switch. While false, every summary is unlocked and no
  /// subscription screens appear. Turn on once the subscription products
  /// exist in both stores.
  static const subscriptionsEnabled = bool.fromEnvironment(
    'SUBSCRIPTIONS',
    defaultValue: false,
  );

  /// Product ids, identical in Play Console and App Store Connect.
  static const monthlyId = 'premium_monthly';
  static const yearlyId = 'premium_yearly';
  static const productIds = {monthlyId, yearlyId};

  /// Free users can read this many key ideas of a locked book as a preview.
  static const freePreviewIdeas = 2;

  /// If the store cannot be reached (offline), keep a known subscriber
  /// unlocked for this long since the last successful check.
  static const offlineGrace = Duration(days: 7);

  /// Android package name / iOS bundle id, used for "Manage subscription".
  static const androidPackage = 'com.bookwormsummaries.app';
}
