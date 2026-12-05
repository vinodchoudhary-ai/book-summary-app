import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// In-app copies of the legal pages. The same text must also be on the
/// website, because Google Play and the App Store need a public URL.
/// DRAFTS: have a lawyer review before launch.
class LegalPage {
  final String title;
  final IconData icon;
  final String body;

  const LegalPage(this.title, this.icon, this.body);

  static const all = [about, privacy, terms, refunds, copyright];

  static const about = LegalPage(
    'About these summaries',
    Icons.info_outline,
    '''
${AppInfo.name} explains the main ideas of popular non-fiction books in simple words, so you can learn faster and choose which books to read in full.

Every summary is written by our team in our own words. We organise each one by idea, add our own examples and action steps, and quote the book only briefly, with credit.

${AppInfo.disclaimer}
''',
  );

  static const privacy = LegalPage(
    'Privacy policy',
    Icons.privacy_tip_outlined,
    '''
Last updated: DRAFT. Replace before launch.

Summary: we do not ask for your name, email or phone number. Your reading data stays on your phone. The free app shows ads from Google AdMob, and Google collects some device data to show them.

What stays on your phone: bookmarks, saved books, reading streak, quiz results, flashcard progress and settings. We do not receive them.

Ads (Google AdMob): the free version shows a small banner at the bottom of the screen. To show and measure ads, Google may collect your device's advertising ID, IP address (used for approximate location), device and app information, and how you interact with ads. Google uses this as described in its policy at https://policies.google.com/technologies/partner-sites. Where the law requires it, the app asks for your consent before personalised ads are shown, and you can change your choice any time in Settings > Ad privacy choices. You can also reset or delete your advertising ID in your phone's settings.

Purchases: if you buy "Remove ads" or a subscription, Google Play or Apple handles the payment. We never see your card, UPI or bank details. The app keeps only your purchase status on your phone and checks it with the store.

Reminders: if you turn on the daily idea reminder, the notification is scheduled on your phone. No data leaves your device.

What we do not do: we do not sell your data, build profiles of you, or share your reading history.

Deleting your data: go to Settings > Delete my data, or uninstall the app. To stop personalised ads, use Settings > Ad privacy choices or your phone's ad settings.

Age: the app is meant for people aged 18 and over.

Contact and grievance officer: ${AppInfo.supportEmail}. We acknowledge complaints within 48 hours and resolve them within one month.

This policy follows India's Digital Personal Data Protection Act, 2023 and its Rules.
''',
  );

  static const terms = LegalPage('Terms of use', Icons.description_outlined, '''
Last updated: DRAFT. Replace before launch.

The summaries are for personal learning. Do not copy, resell or republish them.

The summaries give general information. They are not financial, investment, legal, medical or psychological advice. Talk to a qualified professional before acting on anything you read here, especially about money and trading.

We work to keep summaries accurate, but they are short and cannot cover everything in a book. Read the full book for complete detail.

These terms are governed by the laws of India.
''');

  static const refunds = LegalPage(
    'Subscriptions and refunds',
    Icons.autorenew,
    '''
Last updated: DRAFT. Replace before launch.

Premium is an auto-renewing subscription sold through Google Play or the Apple App Store. The price, billing period and any free trial are shown on the store's payment screen before you confirm.

Renewal: your subscription renews automatically at the end of each period unless you cancel at least 24 hours before the renewal date. Your bank or UPI app may also send a notice before each auto-debit.

Cancelling: open Settings, then Manage subscription, or go to Google Play > Payments and subscriptions, or your Apple ID > Subscriptions. Cancelling takes effect at the end of the current paid period, and you keep Premium until then.

Free trials: if you cancel before a free trial ends, you are not charged.

Refunds: Google Play refunds most purchases requested within 48 hours. After that, and for Apple purchases, request a refund from the store. For duplicate charges or billing errors, email ${AppInfo.supportEmail} and we will help.

Failed payments: if a renewal payment fails, the store retries for a short period and you keep access during that time.
''',
  );

  static const copyright = LegalPage(
    'Copyright and takedown',
    Icons.copyright,
    '''
We respect authors and publishers. Our summaries explain ideas in our own words and point readers to the full book.

If you own the rights to a book and have a concern about our summary of it, email ${AppInfo.supportEmail} with:
1. The book title and the summary in our app.
2. Proof that you own or represent the rights.
3. What you would like us to change or remove.

We reply within 48 hours and, where the concern is reasonable, remove or change the summary within 7 days.

We also welcome authors and publishers who want to work with us on official summaries.
''',
  );
}
