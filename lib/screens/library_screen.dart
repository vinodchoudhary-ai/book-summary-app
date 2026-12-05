import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../models/book.dart';
import '../theme.dart';
import '../widgets/book_cover.dart';
import 'book_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  Future<List<BookMeta>>? _books;
  String _query = '';
  String? _category;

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
          if (snap.hasError) {
            return Center(child: Text('Could not load books: ${snap.error}'));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = snap.data!;
          final categories = {for (final b in all) b.category}.toList();
          final q = _query.toLowerCase();
          final shown = all.where((b) {
            final matchQ =
                q.isEmpty ||
                b.title.toLowerCase().contains(q) ||
                b.author.toLowerCase().contains(q) ||
                b.category.toLowerCase().contains(q);
            return matchQ && (_category == null || b.category == _category);
          }).toList();
          final featured = all.isEmpty
              ? null
              : all[DateTime.now().difference(DateTime(2026)).inDays %
                    all.length];

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppInfo.name,
                              style: Theme.of(context).textTheme.headlineMedium!
                                  .copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              AppInfo.tagline,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      ListenableBuilder(
                        listenable: progress,
                        builder: (_, _) => Chip(
                          avatar: const Icon(
                            Icons.local_fire_department,
                            color: Colors.deepOrange,
                            size: 18,
                          ),
                          label: Text('${progress.streak} day streak'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search books, authors, topics',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      _chip(
                        'All',
                        _category == null,
                        () => setState(() => _category = null),
                      ),
                      for (final c in categories)
                        _chip(
                          c,
                          _category == c,
                          () => setState(() => _category = c),
                        ),
                    ],
                  ),
                ),
              ),
              if (featured != null && _query.isEmpty && _category == null)
                SliverToBoxAdapter(child: _Featured(book: featured)),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: shown.isEmpty
                    ? const SliverToBoxAdapter(
                        child: Center(
                          child: Text('No books match your search.'),
                        ),
                      )
                    : SliverList.separated(
                        itemCount: shown.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (_, i) => BookTile(book: shown[i]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    ),
  );
}

class _Featured extends StatelessWidget {
  const _Featured({required this.book});
  final BookMeta book;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Card(
        color: book.color.withValues(alpha: 0.12),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => openBook(context, book),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                BookCover(book: book, width: 90),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BOOK OF THE DAY',
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        book.title,
                        style: Theme.of(context).textTheme.titleLarge!
                            .copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        book.hook,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookTile extends StatelessWidget {
  const BookTile({super.key, required this.book});
  final BookMeta book;

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final progress = scope.progress;
    final done = progress.isFinished(book.id);
    final locked = !book.isFree && !scope.entitlements.isPremium;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => openBook(context, book),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BookCover(book: book, width: 70),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                Text(book.author, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 4),
                Text(book.hook, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _meta(Icons.schedule, '${book.minutes} min'),
                    _meta(Icons.label_outline, book.category),
                    if (book.isFree && scope.entitlements.enabled)
                      _meta(Icons.lock_open, 'Free'),
                    if (locked) _meta(Icons.workspace_premium, 'Premium'),
                    if (book.languages.length > 1)
                      _meta(
                        Icons.translate,
                        book.languages.map((l) => l.shortLabel).join(' · '),
                      ),
                    if (done) _meta(Icons.check_circle, 'Finished'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _meta(IconData icon, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14),
      const SizedBox(width: 3),
      Flexible(
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12),
        ),
      ),
    ],
  );
}

void openBook(BuildContext context, BookMeta book) {
  Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => BookDetailScreen(book: book)));
}
