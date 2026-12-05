import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ads/ad_banner.dart';
import '../app_scope.dart';
import '../models/book.dart';
import '../models/content_language.dart';
import '../theme.dart';
import '../widgets/book_cover.dart';
import 'paywall_screen.dart';
import 'quiz_screen.dart';
import 'reader_screen.dart';
import 'speed_reader_screen.dart';

class BookDetailScreen extends StatefulWidget {
  const BookDetailScreen({super.key, required this.book});
  final BookMeta book;

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  Future<BookSummary>? _summary;
  ContentLanguage? _lang;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_summary != null) return;
    final preferred = AppScope.of(context).progress.language;
    _load(
      widget.book.languages.contains(preferred)
          ? preferred
          : ContentLanguage.en,
    );
  }

  void _load(ContentLanguage lang) {
    _lang = lang;
    _summary = AppScope.of(context).library
        .summary(widget.book, language: lang);
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final progress = AppScope.of(context).progress;
    final ent = AppScope.of(context).entitlements;
    final locked = !book.isFree && !ent.isPremium;
    return Scaffold(
      bottomNavigationBar: const WithAdBanner(),
      body: FutureBuilder<BookSummary>(
        future: _summary,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text('Could not open summary: ${snap.error}'));
          }
          final s = snap.data;
          return ListenableBuilder(
            listenable: progress,
            builder: (context, _) {
              final saved = progress.saved.contains(book.id);
              final bm = progress.bookmark(book.id);
              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 300,
                    pinned: true,
                    backgroundColor: book.color,
                    foregroundColor: Colors.white,
                    actions: [
                      IconButton(
                        tooltip: saved
                            ? 'Remove from My books'
                            : 'Save to My books',
                        icon: Icon(
                          saved ? Icons.bookmark : Icons.bookmark_add_outlined,
                        ),
                        onPressed: () => progress.toggleSaved(book.id),
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: Container(
                        color: book.color,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(top: 60),
                        child: BookCover(book: book, width: 150),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList.list(
                      children: [
                        Text(
                          book.title,
                          style: Theme.of(context).textTheme.headlineSmall!
                              .copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'by ${book.author}',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: [
                            Chip(label: Text('${book.minutes} min read')),
                            Chip(label: Text(book.category)),
                            if (s != null)
                              Chip(label: Text('${s.ideas.length} key ideas')),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (book.languages.length > 1) ...[
                          SegmentedButton<ContentLanguage>(
                            showSelectedIcon: false,
                            segments: [
                              for (final l in book.languages)
                                ButtonSegment(value: l, label: Text(l.label)),
                            ],
                            selected: {_lang ?? ContentLanguage.en},
                            onSelectionChanged: (v) {
                              setState(() => _load(v.first));
                              progress.setLanguage(v.first);
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                        Text(book.hook, style: readingStyle(context)),
                        const SizedBox(height: 20),
                        if (s == null)
                          const Center(child: CircularProgressIndicator())
                        else ...[
                          FilledButton.icon(
                            icon: const Icon(Icons.menu_book),
                            label: Text(
                              locked
                                  ? 'Read free preview'
                                  : (bm == null ? 'Read' : 'Continue reading'),
                            ),
                            onPressed: () => _push(ReaderScreen(summary: s)),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.headphones),
                                  label: const Text('Listen'),
                                  onPressed: () => _push(
                                    locked
                                        ? const PaywallScreen()
                                        : ReaderScreen(
                                            summary: s,
                                            autoListen: true,
                                          ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.speed),
                                  label: const Text('Speed read'),
                                  onPressed: () => _push(
                                    locked
                                        ? const PaywallScreen()
                                        : SpeedReaderScreen(summary: s),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (locked) ...[
                            const SizedBox(height: 8),
                            TextButton.icon(
                              icon: const Icon(Icons.workspace_premium),
                              label: const Text(
                                'Unlock all summaries with Premium',
                              ),
                              onPressed: () => _push(const PaywallScreen()),
                            ),
                          ],
                          const SizedBox(height: 24),
                          Text(
                            'What you will learn',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 8),
                          for (var i = 0; i < s.ideas.length; i++)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: book.color.withValues(
                                  alpha: 0.15,
                                ),
                                child: Text(
                                  '${i + 1}',
                                  style: TextStyle(
                                    color: book.color,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              title: Text(s.ideas[i].title),
                              onTap: () => _push(
                                ReaderScreen(summary: s, startSection: i),
                              ),
                            ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            icon: Icon(
                              progress.isFinished(book.id)
                                  ? Icons.verified
                                  : Icons.quiz_outlined,
                            ),
                            label: Text(
                              progress.isFinished(book.id)
                                  ? 'Finished. Retake the quiz'
                                  : 'Take the 3-question quiz',
                            ),
                            onPressed: () => _push(QuizScreen(summary: s)),
                          ),
                          if (s.buyUrl != null) ...[
                            const SizedBox(height: 8),
                            TextButton.icon(
                              icon: const Icon(Icons.shopping_bag_outlined),
                              label: const Text('Buy the full book'),
                              onPressed: () => launchUrl(
                                Uri.parse(s.buyUrl!),
                                mode: LaunchMode.externalApplication,
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          Text(
                            AppInfo.disclaimer,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ],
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

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
}
