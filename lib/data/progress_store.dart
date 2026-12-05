import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../learn/flashcards.dart';
import '../models/content_language.dart';

/// Reading progress kept only on the phone (no account, no server),
/// which keeps the free app almost free of personal data.
class ProgressStore extends ChangeNotifier {
  ProgressStore(this._prefs);

  final SharedPreferences _prefs;

  static Future<ProgressStore> open() async =>
      ProgressStore(await SharedPreferences.getInstance());

  // ---- Bookmarks: index of the key idea the reader was on (-1 = intro).
  int? bookmark(String bookId) => _prefs.getInt('bm.$bookId');

  Future<void> setBookmark(String bookId, int section) async {
    await _prefs.setInt('bm.$bookId', section);
    notifyListeners();
  }

  // ---- Speed reader position (word index).
  int speedPosition(String bookId) => _prefs.getInt('sp.$bookId') ?? 0;

  Future<void> setSpeedPosition(String bookId, int word) =>
      _prefs.setInt('sp.$bookId', word);

  // ---- Finished books (passed the quiz).
  bool isFinished(String bookId) => _prefs.getBool('done.$bookId') ?? false;

  Future<void> markFinished(String bookId) async {
    await _prefs.setBool('done.$bookId', true);
    await _touchStreak();
    notifyListeners();
  }

  // ---- Saved for later.
  Set<String> get saved => (_prefs.getStringList('saved') ?? []).toSet();

  Future<void> toggleSaved(String bookId) async {
    final s = saved;
    s.contains(bookId) ? s.remove(bookId) : s.add(bookId);
    await _prefs.setStringList('saved', s.toList());
    notifyListeners();
  }

  // ---- Settings.
  double get textScale => _prefs.getDouble('textScale') ?? 1.0;
  Future<void> setTextScale(double v) async {
    await _prefs.setDouble('textScale', v);
    notifyListeners();
  }

  /// Preferred language for summaries (used when a book has it).
  ContentLanguage get language =>
      ContentLanguage.fromCode(_prefs.getString('lang'));
  Future<void> setLanguage(ContentLanguage l) async {
    await _prefs.setString('lang', l.code);
    notifyListeners();
  }

  bool get darkMode => _prefs.getBool('dark') ?? false;
  Future<void> setDarkMode(bool v) async {
    await _prefs.setBool('dark', v);
    notifyListeners();
  }

  int get wpm => _prefs.getInt('wpm') ?? 300;
  Future<void> setWpm(int v) => _prefs.setInt('wpm', v);

  double get speechRate => _prefs.getDouble('speechRate') ?? 0.45;
  Future<void> setSpeechRate(double v) => _prefs.setDouble('speechRate', v);

  // ---- Daily reading streak.
  int get streak {
    final last = _prefs.getString('streakDay');
    if (last == null) return 0;
    final gap = _today().difference(DateTime.parse(last)).inDays;
    return gap <= 1 ? (_prefs.getInt('streak') ?? 0) : 0;
  }

  /// Call when the user reads something today.
  Future<void> recordReading() => _touchStreak();

  Future<void> _touchStreak() async {
    final today = _today();
    final last = _prefs.getString('streakDay');
    var count = _prefs.getInt('streak') ?? 0;
    if (last == null) {
      count = 1;
    } else {
      final gap = today.difference(DateTime.parse(last)).inDays;
      if (gap == 0) return;
      count = gap == 1 ? count + 1 : 1;
    }
    await _prefs.setInt('streak', count);
    await _prefs.setString('streakDay', today.toIso8601String());
    notifyListeners();
  }

  // ---- Daily idea reminder (local notification, no server).
  bool get reminderOn => _prefs.getBool('remind.on') ?? false;

  /// Minutes after midnight; default 8:00 AM.
  int get reminderMinutes => _prefs.getInt('remind.at') ?? 8 * 60;

  Future<void> setReminder({required bool on, int? minutes}) async {
    await _prefs.setBool('remind.on', on);
    if (minutes != null) await _prefs.setInt('remind.at', minutes);
    notifyListeners();
  }

  // ---- Flashcards (spaced repetition).
  late final FlashcardStore flashcards = FlashcardStore(
    _prefs,
    clock: () => clock(),
  );

  Future<void> reviewCard(String cardId, Recall recall) async {
    await flashcards.review(cardId, recall);
    await _touchStreak();
    notifyListeners();
  }

  /// Books the reader has opened or finished: their ideas become cards.
  bool hasStarted(String bookId) =>
      bookmark(bookId) != null || isFinished(bookId);

  // ---- Name printed on learning-path certificates.
  String get certificateName => _prefs.getString('cert.name') ?? '';
  Future<void> setCertificateName(String v) =>
      _prefs.setString('cert.name', v.trim());

  /// "Delete my data" in Settings.
  Future<void> clearAll() async {
    await _prefs.clear();
    notifyListeners();
  }

  @visibleForTesting
  DateTime Function() clock = DateTime.now;

  DateTime _today() {
    final n = clock();
    return DateTime(n.year, n.month, n.day);
  }
}
