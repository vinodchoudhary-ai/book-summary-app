import 'package:material_ui/material_ui.dart';

import 'content_language.dart';

/// One entry in the library index (assets/books/index.json).
class BookMeta {
  final String id;
  final String title;
  final String author;
  final String category;
  final int minutes;
  final String hook;
  final Color color;
  final Color accent;
  final bool isFree;

  /// Languages this summary is available in (English always first).
  final List<ContentLanguage> languages;

  const BookMeta({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.minutes,
    required this.hook,
    required this.color,
    required this.accent,
    required this.isFree,
    this.languages = const [ContentLanguage.en],
  });

  factory BookMeta.fromJson(Map<String, dynamic> j) => BookMeta(
    id: j['id'] as String,
    title: j['title'] as String,
    author: j['author'] as String,
    category: j['category'] as String,
    minutes: (j['minutes'] as num).toInt(),
    hook: j['hook'] as String,
    color: parseHex(j['color'] as String),
    accent: parseHex(j['accent'] as String),
    isFree: (j['free'] as bool?) ?? false,
    languages: ((j['languages'] as List?) ?? ['en'])
        .map((c) => ContentLanguage.fromCode(c as String))
        .toList(),
  );
}

/// A key idea inside a summary.
class KeyIdea {
  final String title;
  final List<String> paragraphs;
  final String takeaway;
  final String action;

  const KeyIdea({
    required this.title,
    required this.paragraphs,
    required this.takeaway,
    required this.action,
  });

  factory KeyIdea.fromJson(Map<String, dynamic> j) => KeyIdea(
    title: j['title'] as String,
    paragraphs: (j['body'] as List).cast<String>(),
    takeaway: j['takeaway'] as String,
    action: j['action'] as String,
  );

  /// All readable text of this idea, in reading order.
  String get fullText => [title, ...paragraphs, takeaway, action].join('\n\n');
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> j) => QuizQuestion(
    question: j['q'] as String,
    options: (j['options'] as List).cast<String>(),
    answer: (j['answer'] as num).toInt(),
  );
}

/// A full summary (assets/books/ID.json).
class BookSummary {
  final BookMeta meta;
  final ContentLanguage language;
  final String intro;
  final List<KeyIdea> ideas;
  final String closing;
  final List<QuizQuestion> quiz;
  final String? buyUrl;

  const BookSummary({
    required this.meta,
    this.language = ContentLanguage.en,
    required this.intro,
    required this.ideas,
    required this.closing,
    required this.quiz,
    this.buyUrl,
  });

  factory BookSummary.fromJson(
    BookMeta meta,
    Map<String, dynamic> j, {
    ContentLanguage language = ContentLanguage.en,
  }) => BookSummary(
    meta: meta,
    language: language,
    intro: j['intro'] as String,
    ideas: (j['ideas'] as List)
        .map((e) => KeyIdea.fromJson(e as Map<String, dynamic>))
        .toList(),
    closing: j['closing'] as String,
    quiz: (j['quiz'] as List)
        .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
        .toList(),
    buyUrl: j['buyUrl'] as String?,
  );

  int get wordCount => allWords.length;

  /// Every word in reading order, used by the speed reader.
  List<String> get allWords => [
    intro,
    ...ideas.map((i) => i.fullText),
    closing,
  ].join(' ').split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
}

Color parseHex(String hex) {
  final h = hex.replaceFirst('#', '');
  return Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
}
