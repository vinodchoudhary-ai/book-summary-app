import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ads/ad_config.dart';
import 'ads/ads_controller.dart';
import 'app_scope.dart';
import 'billing/billing_config.dart';
import 'billing/entitlements.dart';
import 'data/library.dart';
import 'data/progress_store.dart';
import 'learn/reminders.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final progress = ProgressStore(prefs);
  final useStore =
      AdConfig.supported &&
      (BillingConfig.subscriptionsEnabled || AdConfig.adsEnabled);
  final entitlements = useStore
      ? Entitlements(
          enabled: BillingConfig.subscriptionsEnabled,
          removeAdsEnabled: AdConfig.adsEnabled,
          store: PluginStoreGateway(),
          prefs: prefs,
        )
      : Entitlements.disabled();
  final library = Library();
  final ads = AdsController(enabled: AdConfig.adsEnabled && AdConfig.supported);
  runApp(
    BookWormApp(
      library: library,
      progress: progress,
      entitlements: entitlements,
      ads: ads,
    ),
  );
  // Talk to the store and ask for ad consent after the first frame.
  entitlements.start();
  ads.start();
  // Keep the next two weeks of daily-idea reminders planned.
  refreshReminders(library, progress).ignore();
}

class BookWormApp extends StatelessWidget {
  BookWormApp({
    super.key,
    required this.library,
    required this.progress,
    Entitlements? entitlements,
    AdsController? ads,
  }) : entitlements = entitlements ?? Entitlements.disabled(),
       ads = ads ?? AdsController(enabled: false);

  final Library library;
  final ProgressStore progress;
  final Entitlements entitlements;
  final AdsController ads;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      library: library,
      progress: progress,
      entitlements: entitlements,
      ads: ads,
      child: ListenableBuilder(
        listenable: Listenable.merge([progress, entitlements]),
        builder: (context, _) => MaterialApp(
          title: AppInfo.name,
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: progress.darkMode ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(progress.textScale)),
            child: child!,
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
