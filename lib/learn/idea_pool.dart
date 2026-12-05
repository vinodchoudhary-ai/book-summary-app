import '../data/library.dart';
import '../models/book.dart';
import '../models/content_language.dart';

/// One key idea from one book, with where it came from.
class IdeaRef {
  const IdeaRef(this.book, this.index, this.idea);

  final BookMeta book;
  final int index;
  final KeyIdea idea;

  /// Stable id used by flashcards: `bookId#ideaIndex`.
  String get id => '${book.id}#$index';
}

/// Every key idea in the library, interleaved book by book so that two
/// days in a row rarely show ideas from the same book.
Future<List<IdeaRef>> allIdeas(
  Library library, {
  ContentLanguage language = ContentLanguage.en,
  bool Function(BookMeta book)? where,
}) async {
  final books = (await library.books()).where(where ?? (_) => true).toList();
  final perBook = <List<IdeaRef>>[];
  for (final b in books) {
    final s = await library.summary(b, language: language);
    perBook.add([
      for (var i = 0; i < s.ideas.length; i++) IdeaRef(b, i, s.ideas[i]),
    ]);
  }
  final out = <IdeaRef>[];
  for (var round = 0; ; round++) {
    var added = false;
    for (final list in perBook) {
      if (round < list.length) {
        out.add(list[round]);
        added = true;
      }
    }
    if (!added) break;
  }
  return out;
}

/// Days since 1 Jan 2026, used to rotate the "idea of the day".
int dayNumber(DateTime d) =>
    DateTime(d.year, d.month, d.day).difference(DateTime(2026)).inDays;

/// The idea shown on [day]. Same idea all day, a new one tomorrow.
IdeaRef? ideaForDay(List<IdeaRef> pool, DateTime day) =>
    pool.isEmpty ? null : pool[dayNumber(day) % pool.length];
