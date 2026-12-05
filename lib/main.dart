import 'package:material_ui/material_ui.dart';

import 'app_scope.dart';
import 'data/library.dart';
import 'data/progress_store.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final progress = await ProgressStore.open();
  runApp(BookWormApp(library: Library(), progress: progress));
}

class BookWormApp extends StatelessWidget {
  const BookWormApp({super.key, required this.library, required this.progress});

  final Library library;
  final ProgressStore progress;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      library: library,
      progress: progress,
      child: ListenableBuilder(
        listenable: progress,
        builder: (context, _) => MaterialApp(
          title: AppInfo.name,
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: progress.darkMode ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(progress.textScale),
            ),
            child: child!,
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
