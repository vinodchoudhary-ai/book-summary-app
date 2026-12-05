import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_scope.dart';
import 'billing/billing_config.dart';
import 'billing/entitlements.dart';
import 'data/library.dart';
import 'data/progress_store.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final progress = ProgressStore(prefs);
  final entitlements = BillingConfig.subscriptionsEnabled
      ? Entitlements(enabled: true, store: PluginStoreGateway(), prefs: prefs)
      : Entitlements.disabled();
  runApp(
    BookWormApp(
      library: Library(),
      progress: progress,
      entitlements: entitlements,
    ),
  );
  // Talk to the store after the first frame so start-up stays fast.
  entitlements.start();
}

class BookWormApp extends StatelessWidget {
  BookWormApp({
    super.key,
    required this.library,
    required this.progress,
    Entitlements? entitlements,
  }) : entitlements = entitlements ?? Entitlements.disabled();

  final Library library;
  final ProgressStore progress;
  final Entitlements entitlements;

  @override
  Widget build(BuildContext context) {
    final ent = entitlements;
    return AppScope(
      library: library,
      progress: progress,
      entitlements: ent,
      child: ListenableBuilder(
        listenable: Listenable.merge([progress, ent]),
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
