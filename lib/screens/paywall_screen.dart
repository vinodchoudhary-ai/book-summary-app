import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_scope.dart';
import '../billing/billing_config.dart';
import '../legal.dart';
import 'settings_screen.dart';

/// Subscription screen. Prices, trial and currency all come from the store.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final ent = AppScope.of(context).entitlements;
    return Scaffold(
      appBar: AppBar(title: const Text('Premium')),
      body: ListenableBuilder(
        listenable: ent,
        builder: (context, _) {
          if (ent.isPremium) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && Navigator.canPop(context)) Navigator.pop(context);
            });
          }
          final products = ent.products;
          _selected ??=
              products
                  .where((p) => p.id == BillingConfig.yearlyId)
                  .map((p) => p.id)
                  .firstOrNull ??
              products.firstOrNull?.id;
          final chosen = products.where((p) => p.id == _selected).firstOrNull;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Unlock every summary',
                style: Theme.of(context).textTheme.headlineSmall!
                    .copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              for (final b in const [
                'Every summary, with new books every week',
                'Listen with read-aloud and use the speed reader',
                'Read offline, anywhere',
                'Quizzes and streaks to help you remember',
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(b)),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              if (!ent.storeAvailable || products.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Subscriptions are not available right now. Check your '
                      'internet connection and that you are signed in to the store.',
                    ),
                  ),
                )
              else
                for (final p in products)
                  _PlanTile(
                    product: p,
                    selected: p.id == _selected,
                    best: p.id == BillingConfig.yearlyId,
                    onTap: () => setState(() => _selected = p.id),
                  ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: chosen == null || ent.busy
                    ? null
                    : () => ent.buy(chosen),
                child: ent.busy
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Continue'),
              ),
              if (ent.lastError != null) ...[
                const SizedBox(height: 8),
                Text(ent.lastError!, style: const TextStyle(color: Colors.red)),
              ],
              TextButton(
                onPressed: ent.storeAvailable ? () => ent.refresh() : null,
                child: const Text('Restore purchases'),
              ),
              const SizedBox(height: 8),
              Text(renewalTerms, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                children: [
                  TextButton(
                    onPressed: () => _open(context, LegalPage.terms),
                    child: const Text('Terms of use'),
                  ),
                  TextButton(
                    onPressed: () => _open(context, LegalPage.privacy),
                    child: const Text('Privacy policy'),
                  ),
                  TextButton(
                    onPressed: () => _open(context, LegalPage.refunds),
                    child: const Text('Subscriptions and refunds'),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void _open(BuildContext context, LegalPage page) =>
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => LegalScreen(page: page)));
}

String get storeName =>
    !kIsWeb && Platform.isIOS ? 'your Apple ID settings' : 'Google Play';

String get renewalTerms =>
    'Your subscription renews automatically at the price shown until you '
    'cancel. Payment is charged to your ${!kIsWeb && Platform.isIOS ? 'Apple ID' : 'Google Play'} '
    'account. Cancel any time in $storeName at least 24 hours before the '
    'renewal date; you keep Premium until the end of the paid period. If a '
    'free trial is offered, the store shows it before you confirm, and you '
    'are charged only if you do not cancel before it ends.';

/// Opens the store's own page where the user can cancel or change plans.
Future<void> openManageSubscription(String? productId) {
  final url = !kIsWeb && Platform.isIOS
      ? 'https://apps.apple.com/account/subscriptions'
      : 'https://play.google.com/store/account/subscriptions'
            '?package=${BillingConfig.androidPackage}'
            '${productId == null ? '' : '&sku=$productId'}';
  return launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.product,
    required this.selected,
    required this.best,
    required this.onTap,
  });

  final ProductDetails product;
  final bool selected;
  final bool best;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final period = product.id == BillingConfig.yearlyId
        ? 'per year'
        : 'per month';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? scheme.primary : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.id == BillingConfig.yearlyId
                          ? 'Yearly'
                          : 'Monthly',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text('${product.price} $period'),
                  ],
                ),
              ),
              if (best)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Best value',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
