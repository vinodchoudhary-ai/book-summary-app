import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/book.dart';

/// A guided reading path, e.g. "Trading psychology in 5 books"
/// (assets/paths.json). Finishing every book earns a certificate.
class LearningPath {
  const LearningPath({
    required this.id,
    required this.title,
    required this.blurb,
    required this.bookIds,
  });

  final String id;
  final String title;
  final String blurb;
  final List<String> bookIds;

  factory LearningPath.fromJson(Map<String, dynamic> j) => LearningPath(
    id: j['id'] as String,
    title: j['title'] as String,
    blurb: j['blurb'] as String,
    bookIds: (j['books'] as List).cast<String>(),
  );

  /// Books of this path that are already in the app, in path order.
  List<BookMeta> available(List<BookMeta> library) => [
    for (final id in bookIds) ...library.where((b) => b.id == id),
  ];

  /// True when every book in the path is in the app.
  bool isComplete(List<BookMeta> library) =>
      available(library).length == bookIds.length;

  int finishedCount(bool Function(String bookId) isFinished) =>
      bookIds.where(isFinished).length;

  bool earned(List<BookMeta> library, bool Function(String) isFinished) =>
      isComplete(library) && finishedCount(isFinished) == bookIds.length;

  static Future<List<LearningPath>> load([AssetBundle? bundle]) async {
    final raw = await (bundle ?? rootBundle).loadString('assets/paths.json');
    return ((jsonDecode(raw) as Map<String, dynamic>)['paths'] as List)
        .map((e) => LearningPath.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
