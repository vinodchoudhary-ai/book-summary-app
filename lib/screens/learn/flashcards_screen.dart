import 'package:material_ui/material_ui.dart';

import '../../ads/ad_banner.dart';
import '../../app_scope.dart';
import '../../learn/flashcards.dart';
import '../../learn/idea_pool.dart';

/// Review session: see the idea's title, try to recall the lesson, flip,
/// then say how well you remembered. Cards come back on a growing
/// schedule (1, 3, 7, 16, 35, 90 days).
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key, required this.cards});
  final List<IdeaRef> cards;

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  late List<IdeaRef> _queue;
  int _pos = 0;
  bool _flipped = false;
  int _reviewed = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _queue = AppScope.of(context).progress.flashcards.dueCards(widget.cards);
  }

  Future<void> _answer(Recall r) async {
    final card = _queue[_pos];
    await AppScope.of(context).progress.reviewCard(card.id, r);
    setState(() {
      _reviewed++;
      // Forgotten cards come back at the end of today's session.
      if (r == Recall.again) _queue.add(card);
      _pos++;
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = _pos >= _queue.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcards'),
        actions: [
          if (!done)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(child: Text('${_pos + 1} / ${_queue.length}')),
            ),
        ],
      ),
      bottomNavigationBar: const WithAdBanner(),
      body: done
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.celebration, size: 56),
                    const SizedBox(height: 12),
                    Text(
                      _reviewed == 0
                          ? 'Nothing to review right now.'
                          : 'Done for today: $_reviewed cards reviewed.',
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Come back tomorrow. Short daily reviews beat long '
                      'ones.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : _cardView(theme, _queue[_pos]),
    );
  }

  Widget _cardView(ThemeData theme, IdeaRef c) {
    final color = c.book.color;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _flipped = true),
              child: Card(
                color: _flipped
                    ? color.withValues(alpha: .12)
                    : theme.colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.book.title,
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          c.idea.title,
                          style: theme.textTheme.headlineSmall!.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (!_flipped)
                          Text(
                            'What is the lesson here? Think of it, then tap '
                            'to check.',
                            style: theme.textTheme.bodyLarge,
                          )
                        else ...[
                          Text(
                            c.idea.takeaway,
                            style: theme.textTheme.titleMedium!.copyWith(
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Try this: ${c.idea.action}',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!_flipped)
            FilledButton(
              onPressed: () => setState(() => _flipped = true),
              child: const Text('Show answer'),
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _answer(Recall.again),
                    child: const Text('Forgot'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: () => _answer(Recall.good),
                    child: const Text('Remembered'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: () => _answer(Recall.easy),
                    child: const Text('Easy'),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
