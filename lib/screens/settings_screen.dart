import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_scope.dart';
import '../learn/reminders.dart';
import '../legal.dart';
import '../models/content_language.dart';
import 'paywall_screen.dart';
import '../theme.dart';
import '../billing/billing_config.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = AppScope.of(context).progress;
    final ent = AppScope.of(context).entitlements;
    final ads = AppScope.of(context).ads;
    return SafeArea(
      child: ListenableBuilder(
        listenable: Listenable.merge([progress, ent, ads]),
        builder: (context, _) => ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Settings',
                style: Theme.of(context).textTheme.headlineMedium!
                    .copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            if (ent.enabled) ...[
              const _Header('Subscription'),
              ListTile(
                leading: const Icon(Icons.workspace_premium),
                title: Text(
                  ent.isPremium ? 'Premium is active' : 'Get Premium',
                ),
                subtitle: Text(
                  ent.isPremium
                      ? (ent.activeProduct == BillingConfig.yearlyId
                            ? 'Yearly plan'
                            : 'Monthly plan')
                      : 'Unlock every summary',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: ent.isPremium
                    ? () => openManageSubscription(ent.activeProduct)
                    : () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PaywallScreen(),
                        ),
                      ),
              ),
              if (ent.isPremium)
                ListTile(
                  leading: const Icon(Icons.manage_accounts_outlined),
                  title: const Text('Manage or cancel subscription'),
                  onTap: () => openManageSubscription(ent.activeProduct),
                ),
            ],
            if (ent.removeAdsEnabled || ent.enabled) ...[
              const _Header('Ads and purchases'),
              if (ent.removeAdsEnabled)
                ListTile(
                  leading: Icon(
                    ent.adFree ? Icons.check_circle : Icons.block,
                    color: ent.adFree ? Colors.green : null,
                  ),
                  title: Text(ent.adFree ? 'Ads removed' : 'Remove ads'),
                  subtitle: Text(
                    ent.adFree
                        ? 'Thank you for supporting the app'
                        : ent.removeAdsProduct == null
                        ? 'One-time purchase (store not available right now)'
                        : 'One-time purchase: ${ent.removeAdsProduct!.price}',
                  ),
                  onTap: ent.adFree || ent.removeAdsProduct == null
                      ? null
                      : () => ent.buy(ent.removeAdsProduct!),
                ),
              ListTile(
                leading: const Icon(Icons.restore),
                title: const Text('Restore purchases'),
                subtitle: const Text('Already paid on another phone? Tap here'),
                onTap: ent.refresh,
              ),
              if (ads.privacyOptionsRequired)
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Ad privacy choices'),
                  onTap: ads.showPrivacyOptions,
                ),
            ],
            const _Header('Reading'),
            ListTile(
              title: const Text('Summary language'),
              subtitle: const Text('Used when a book is available in it'),
              trailing: DropdownButton<ContentLanguage>(
                value: progress.language,
                underline: const SizedBox.shrink(),
                items: [
                  for (final l in ContentLanguage.values)
                    DropdownMenuItem(value: l, child: Text(l.label)),
                ],
                onChanged: (l) async {
                  if (l == null) return;
                  final library = AppScope.of(context).library;
                  await progress.setLanguage(l);
                  await refreshReminders(library, progress);
                },
              ),
            ),
            SwitchListTile(
              title: const Text('Dark mode'),
              value: progress.darkMode,
              onChanged: progress.setDarkMode,
            ),
            ListTile(
              title: const Text('Text size'),
              subtitle: Slider(
                min: 0.85,
                max: 1.6,
                divisions: 15,
                value: progress.textScale,
                label: '${(progress.textScale * 100).round()}%',
                onChanged: progress.setTextScale,
              ),
            ),
            ListTile(
              title: const Text('Read-aloud speed'),
              subtitle: StatefulBuilder(
                builder: (context, setLocal) => Slider(
                  min: 0.25,
                  max: 0.8,
                  divisions: 11,
                  value: progress.speechRate,
                  label: progress.speechRate.toStringAsFixed(2),
                  onChanged: (v) {
                    progress.setSpeechRate(v);
                    setLocal(() {});
                  },
                ),
              ),
            ),
            const _Header('About and legal'),
            for (final page in LegalPage.all)
              ListTile(
                leading: Icon(page.icon),
                title: Text(page.title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => LegalScreen(page: page)),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.mail_outline),
              title: const Text('Contact and copyright requests'),
              subtitle: const Text(AppInfo.supportEmail),
              onTap: () =>
                  launchUrl(Uri.parse('mailto:${AppInfo.supportEmail}')),
            ),
            const _Header('Your data'),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: const Text('Delete my data'),
              subtitle: const Text(
                'Removes bookmarks, saved books, streak and quiz results from this phone.',
              ),
              onTap: () => _confirmDelete(context),
            ),
            const SizedBox(height: 24),
            const Center(child: Text('${AppInfo.name} · version 1.0.0')),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final progress = AppScope.of(context).progress;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete all your data?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await progress.clearAll();
      await Reminders.instance.reschedule(
        on: false,
        minutes: 0,
        pool: const [],
      );
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Your data was deleted.')));
      }
    }
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
    child: Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelMedium!.copyWith(
        letterSpacing: 1.1,
        color: Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.page});
  final LegalPage page;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(page.title)),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        for (final p in page.body.trim().split('\n\n'))
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(p, style: const TextStyle(fontSize: 15, height: 1.5)),
          ),
      ],
    ),
  );
}
