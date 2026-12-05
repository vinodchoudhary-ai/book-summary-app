import 'package:material_ui/material_ui.dart';

import '../../ads/ad_banner.dart';
import '../../app_scope.dart';
import '../../learn/idea_pool.dart';
import '../../theme.dart';
import '../book_detail_screen.dart';
import '../quote_card_screen.dart';
import '../reader_screen.dart';

/// The 5-minute "idea of the day": one key idea, its takeaway and one
/// small action, with buttons to listen, share or read the whole book.
class DailyIdeaScreen extends StatefulWidget {
  const DailyIdeaScreen({super.key, required this.idea});
  final IdeaRef idea;

  @override
  State<DailyIdeaScreen> createState() => _DailyIdeaScreenState();
}

class _DailyIdeaScreenState extends State<DailyIdeaScreen> {
  @override
  void initState() {
    super.initState();
    // Reading the daily idea keeps the streak alive.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => AppScope.of(context).progress.recordReading(),
    );
  }

  Future<void> _openReader({bool listen = false}) async {
    final scope = AppScope.of(context);
    final s = await scope.library.summary(
      widget.idea.book,
      language: scope.progress.language,
    );
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReaderScreen(
          summary: s,
          startSection: widget.idea.index,
          autoListen: listen,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final i = widget.idea;
    final color = i.book.color;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Today's idea")),
      bottomNavigationBar: const WithAdBanner(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
        children: [
          Text(
            'FROM ${i.book.title.toUpperCase()}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            i.idea.title,
            style: theme.textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          for (final p in i.idea.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(p, style: readingStyle(context)),
            ),
          _Box(
            color: color,
            icon: Icons.lightbulb_outline,
            title: 'Takeaway',
            text: i.idea.takeaway,
          ),
          _Box(
            color: color,
            icon: Icons.task_alt,
            title: 'Try this today',
            text: i.idea.action,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => _openReader(listen: true),
                icon: const Icon(Icons.volume_up),
                label: const Text('Listen'),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => QuoteCardScreen(
                      book: i.book,
                      ideaTitle: i.idea.title,
                      text: i.idea.takeaway,
                    ),
                  ),
                ),
                icon: const Icon(Icons.share),
                label: const Text('Share card'),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BookDetailScreen(book: i.book),
                  ),
                ),
                icon: const Icon(Icons.menu_book),
                label: const Text('See the book'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({
    required this.color,
    required this.icon,
    required this.title,
    required this.text,
  });
  final Color color;
  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(14),
      border: Border(left: BorderSide(color: color, width: 4)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(text, style: readingStyle(context).copyWith(fontSize: 16)),
      ],
    ),
  );
}
