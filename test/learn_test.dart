import 'dart:convert';
import 'dart:io';

import 'package:book_worm/learn/flashcards.dart';
import 'package:book_worm/learn/idea_pool.dart';
import 'package:book_worm/learn/learning_paths.dart';
import 'package:book_worm/models/book.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

BookMeta _book(String id) => BookMeta.fromJson({
  'id': id,
  'title': id,
  'author': 'A',
  'category': 'C',
  'minutes': 10,
  'hook': 'h',
  'color': '#123456',
  'accent': '#654321',
});

List<IdeaRef> _cards(String id, int n) => [
  for (var i = 0; i < n; i++)
    IdeaRef(
      _book(id),
      i,
      KeyIdea(
        title: 't$i',
        paragraphs: const ['p'],
        takeaway: 'k',
        action: 'a',
      ),
    ),
];

void main() {
  test('idea of the day changes daily and wraps around', () {
    final pool = _cards('b', 3);
    final d = DateTime(2026, 12, 5);
    expect(
      ideaForDay(pool, d)!.index,
      isNot(ideaForDay(pool, d.add(const Duration(days: 1)))!.index),
    );
    expect(
      ideaForDay(pool, d)!.index,
      ideaForDay(pool, d.add(const Duration(days: 3)))!.index,
    );
    expect(ideaForDay(const [], d), isNull);
  });

  test('flashcards follow the spaced-repetition schedule', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var now = DateTime(2026, 12, 5, 9);
    final store = FlashcardStore(prefs, clock: () => now);
    final cards = _cards('b', 12);

    // New cards are limited to 10 a day.
    expect(store.dueCards(cards).length, 10);

    await store.review(cards[0].id, Recall.good); // box 1 -> 3 days
    await store.review(cards[1].id, Recall.again); // box 0 -> tomorrow
    await store.review(cards[2].id, Recall.easy); // box 2 -> 7 days
    expect(store.isDue(cards[0].id), isFalse);

    now = now.add(const Duration(days: 1));
    expect(store.isDue(cards[1].id), isTrue);
    expect(store.isDue(cards[0].id), isFalse);

    now = now.add(const Duration(days: 2));
    expect(store.isDue(cards[0].id), isTrue);
    expect(store.isDue(cards[2].id), isFalse);
    // Due cards come before new ones.
    expect(store.dueCards(cards).first.id, cards[0].id);

    await store.review(cards[2].id, Recall.easy);
    await store.review(cards[2].id, Recall.easy);
    expect(store.mastered(cards), 1);
  });

  test('learning paths file is valid and certificates need every book', () {
    final raw = File('assets/paths.json').readAsStringSync();
    final paths = ((jsonDecode(raw) as Map)['paths'] as List)
        .map((e) => LearningPath.fromJson(e as Map<String, dynamic>))
        .toList();
    expect(paths, isNotEmpty);
    expect(paths.map((p) => p.id).toSet().length, paths.length);
    for (final p in paths) {
      expect(p.bookIds.length, greaterThanOrEqualTo(2));
      expect(p.bookIds.toSet().length, p.bookIds.length, reason: p.id);
    }
    final p = LearningPath(
      id: 'x',
      title: 'X',
      blurb: '',
      bookIds: const ['a', 'b'],
    );
    final lib = [_book('a')];
    expect(
      p.earned(lib, (_) => true),
      isFalse,
      reason: 'book b not in app yet',
    );
    expect(p.earned([...lib, _book('b')], (id) => id == 'a'), isFalse);
    expect(p.earned([...lib, _book('b')], (_) => true), isTrue);
  });
}
