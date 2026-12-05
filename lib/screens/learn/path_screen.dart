import 'package:material_ui/material_ui.dart';

import '../../ads/ad_banner.dart';
import '../../app_scope.dart';
import '../../learn/learning_paths.dart';
import '../../models/book.dart';
import '../../widgets/book_cover.dart';
import '../book_detail_screen.dart';
import 'certificate_screen.dart';

/// One learning path: its books in order, progress and the certificate.
class PathScreen extends StatelessWidget {
  const PathScreen({super.key, required this.path, required this.books});
  final LearningPath path;
  final List<BookMeta> books;

  @override
  Widget build(BuildContext context) {
    final progress = AppScope.of(context).progress;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(path.title)),
      bottomNavigationBar: const WithAdBanner(),
      body: ListenableBuilder(
        listenable: progress,
        builder: (context, _) {
          final earned = path.earned(books, progress.isFinished);
          final done = path.finishedCount(progress.isFinished);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(path.blurb, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 12),
              LinearProgressIndicator(value: done / path.bookIds.length),
              const SizedBox(height: 6),
              Text(
                '$done of ${path.bookIds.length} books finished. A book '
                'counts as finished when you pass its 3-question quiz.',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              for (var n = 0; n < path.bookIds.length; n++)
                _step(context, n, path.bookIds[n]),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: earned
                    ? () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CertificateScreen(path: path),
                        ),
                      )
                    : null,
                icon: const Icon(Icons.workspace_premium),
                label: Text(
                  earned
                      ? 'Get your certificate'
                      : 'Certificate unlocks when all books are finished',
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _step(BuildContext context, int n, String id) {
    final progress = AppScope.of(context).progress;
    final matches = books.where((b) => b.id == id);
    final book = matches.isEmpty ? null : matches.first;
    final finished = progress.isFinished(id);
    return Card(
      child: ListTile(
        leading: book == null
            ? CircleAvatar(child: Text('${n + 1}'))
            : BookCover(book: book, width: 36),
        title: Text(book?.title ?? _titleFromId(id)),
        subtitle: Text(
          book == null
              ? 'Coming soon'
              : finished
              ? 'Finished'
              : '${book.author} · ${book.minutes} min',
        ),
        trailing: finished
            ? const Icon(Icons.check_circle, color: Colors.green)
            : const Icon(Icons.chevron_right),
        enabled: book != null,
        onTap: book == null
            ? null
            : () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BookDetailScreen(book: book),
                ),
              ),
      ),
    );
  }

  static String _titleFromId(String id) => id
      .split('-')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');
}
