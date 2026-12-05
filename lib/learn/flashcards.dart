import 'package:shared_preferences/shared_preferences.dart';

import 'idea_pool.dart';

/// How well the reader remembered a card.
enum Recall { again, good, easy }

/// Spaced-repetition flashcards built from key ideas (a simple Leitner
/// system). Each card moves up a box when remembered and back to the
/// start when forgotten; higher boxes come back after longer gaps.
class FlashcardStore {
  FlashcardStore(this._prefs, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final SharedPreferences _prefs;
  final DateTime Function() _clock;

  /// Days until the next review for each box.
  static const intervals = [1, 3, 7, 16, 35, 90];

  int _today() => dayNumber(_clock());

  String _key(String cardId) => 'fc.$cardId';

  /// Box (0 = new) and due day for a card, or null if never reviewed.
  (int box, int due)? state(String cardId) {
    final raw = _prefs.getString(_key(cardId));
    if (raw == null) return null;
    final parts = raw.split('|');
    return (int.parse(parts[0]), int.parse(parts[1]));
  }

  bool isDue(String cardId) {
    final s = state(cardId);
    return s == null || s.$2 <= _today();
  }

  /// Cards to review now: due ones first, then new ones (at most
  /// [newPerDay] new cards a day so it never feels like homework).
  List<IdeaRef> dueCards(List<IdeaRef> cards, {int newPerDay = 10}) {
    final due = <IdeaRef>[];
    final fresh = <IdeaRef>[];
    for (final c in cards) {
      final s = state(c.id);
      if (s == null) {
        fresh.add(c);
      } else if (s.$2 <= _today()) {
        due.add(c);
      }
    }
    return [...due, ...fresh.take(newPerDay)];
  }

  Future<void> review(String cardId, Recall recall) async {
    final box = state(cardId)?.$1 ?? 0;
    final next = switch (recall) {
      Recall.again => 0,
      Recall.good => (box + 1).clamp(0, intervals.length - 1),
      Recall.easy => (box + 2).clamp(0, intervals.length - 1),
    };
    final gap = recall == Recall.again ? 1 : intervals[next];
    await _prefs.setString(_key(cardId), '$next|${_today() + gap}');
  }

  /// Number of cards the reader has fully learned (box 3 or higher).
  int mastered(List<IdeaRef> cards) =>
      cards.where((c) => (state(c.id)?.$1 ?? 0) >= 3).length;
}
