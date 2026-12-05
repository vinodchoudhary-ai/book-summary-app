import 'dart:convert';
import 'dart:io';

import 'package:book_worm/data/library.dart';
import 'package:book_worm/data/progress_store.dart';
import 'package:book_worm/main.dart';
import 'package:book_worm/models/book.dart';
import 'package:book_worm/screens/speed_reader_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('content', () {
    final index =
        jsonDecode(File('assets/books/index.json').readAsStringSync()) as Map;

    for (final raw in index['books'] as List) {
      final meta = BookMeta.fromJson(raw as Map<String, dynamic>);
      test('${meta.id} follows the summary rules', () {
        final s = BookSummary.fromJson(
            meta,
            jsonDecode(File('assets/books/${meta.id}.json').readAsStringSync())
                as Map<String, dynamic>);
        // Safe format: 3,000 to 4,000 words, organised as key ideas.
        expect(s.wordCount, inInclusiveRange(3000, 4000));
        expect(s.ideas.length, inInclusiveRange(6, 12));
        expect(s.quiz, hasLength(3));
        for (final q in s.quiz) {
          expect(q.answer, inInclusiveRange(0, q.options.length - 1));
        }
      });
    }
  });

  group('progress', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('streak counts consecutive days and resets after a gap', () async {
      final p = await ProgressStore.open();
      var now = DateTime(2026, 12, 1, 9);
      p.clock = () => now;
      await p.recordReading();
      expect(p.streak, 1);
      now = DateTime(2026, 12, 2, 22);
      await p.recordReading();
      await p.recordReading();
      expect(p.streak, 2);
      now = DateTime(2026, 12, 5);
      expect(p.streak, 0);
      await p.recordReading();
      expect(p.streak, 1);
    });

    test('bookmarks, saved and delete my data', () async {
      final p = await ProgressStore.open();
      await p.setBookmark('a', 3);
      await p.toggleSaved('a');
      await p.markFinished('a');
      expect(p.bookmark('a'), 3);
      expect(p.saved, contains('a'));
      expect(p.isFinished('a'), isTrue);
      await p.clearAll();
      expect(p.bookmark('a'), isNull);
      expect(p.saved, isEmpty);
    });
  });

  test('speed reader focus letter', () {
    expect(focusIndex('a'), 0);
    expect(focusIndex('habit'), 1);
    expect(focusIndex('compound'), 2);
    expect(focusIndex('understanding'), 3);
  });

  testWidgets('library shows the book and opens its page', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final progress = await ProgressStore.open();
    await tester.pumpWidget(BookWormApp(library: Library(), progress: progress));
    await tester.pumpAndSettle();
    expect(find.text('Atomic Habits'), findsWidgets);
    await tester.tap(find.text('Atomic Habits').last);
    await tester.pumpAndSettle();
    expect(find.text('by James Clear'), findsOneWidget);
    expect(find.text('Speed read'), findsOneWidget);
  });
}
