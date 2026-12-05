import 'package:flutter/widgets.dart';

import 'data/library.dart';
import 'data/progress_store.dart';

/// Gives every screen access to the library and the reading progress.
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.library,
    required this.progress,
    required super.child,
  });

  final Library library;
  final ProgressStore progress;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope missing above this widget');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      library != oldWidget.library || progress != oldWidget.progress;
}
