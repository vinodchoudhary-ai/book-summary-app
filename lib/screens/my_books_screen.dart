import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../models/book.dart';
import 'library_screen.dart';

class MyBooksScreen extends StatefulWidget {
  const MyBooksScreen({super.key});

  @override
  State<MyBooksScreen> createState() => _MyBooksScreenState();
}

class _MyBooksScreenState extends State<MyBooksScreen> {
  Future<List<BookMeta>>? _books;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _books ??= AppScope.of(context).library.books();
  }

  @override
  Widget build(BuildContext context) {
    final progress = AppScope.of(context).progress;
    return SafeArea(
      child: FutureBuilder<List<BookMeta>>(
        future: _books,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListenableBuilder(
            listenable: progress,
            builder: (context, _) {
              final all = snap.data!;
              final reading = all
                  .where(
                    (b) =>
                        progress.bookmark(b.id) != null &&
                        !progress.isFinished(b.id),
                  )
                  .toList();
              final saved = all
                  .where((b) => progress.saved.contains(b.id))
                  .toList();
              final finished = all
                  .where((b) => progress.isFinished(b.id))
                  .toList();
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'My books',
                    style: Theme.of(context).textTheme.headlineMedium!
                        .copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${finished.length} finished · ${progress.streak} day streak',
                  ),
                  _section(context, 'Continue reading', reading),
                  _section(context, 'Saved', saved),
                  _section(context, 'Finished', finished),
                  if (reading.isEmpty && saved.isEmpty && finished.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: Center(
                        child: Text(
                          'Books you start, save or finish show up here.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _section(BuildContext context, String title, List<BookMeta> books) {
    if (books.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium!
              .copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        for (final b in books)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: BookTile(book: b),
          ),
      ],
    );
  }
}
