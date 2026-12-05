import 'dart:convert';

import 'package:flutter/services.dart';

import '../learn/learning_paths.dart';
import '../models/book.dart';
import '../models/content_language.dart';

/// Loads summaries bundled with the app, so every book reads offline.
class Library {
  Library({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  List<BookMeta>? _index;
  final Map<String, BookSummary> _cache = {};

  Future<List<BookMeta>> books() async {
    if (_index != null) return _index!;
    final raw = await _bundle.loadString('assets/books/index.json');
    final list = (jsonDecode(raw) as Map<String, dynamic>)['books'] as List;
    _index = list
        .map((e) => BookMeta.fromJson(e as Map<String, dynamic>))
        .toList();
    return _index!;
  }

  List<LearningPath>? _paths;

  /// Learning paths (assets/paths.json).
  Future<List<LearningPath>> paths() async =>
      _paths ??= await LearningPath.load(_bundle);

  Future<List<String>> categories() async {
    final all = await books();
    final seen = <String>{};
    return [
      for (final b in all)
        if (seen.add(b.category)) b.category,
    ];
  }

  Future<BookSummary> summary(
    BookMeta meta, {
    ContentLanguage language = ContentLanguage.en,
  }) async {
    final lang = meta.languages.contains(language)
        ? language
        : ContentLanguage.en;
    final key = '${meta.id}${lang.fileSuffix}';
    final cached = _cache[key];
    if (cached != null) return cached;
    final raw = await _bundle.loadString('assets/books/$key.json');
    final s = BookSummary.fromJson(
      meta,
      jsonDecode(raw) as Map<String, dynamic>,
      language: lang,
    );
    _cache[key] = s;
    return s;
  }
}
