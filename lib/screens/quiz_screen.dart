import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../models/book.dart';

/// Short quiz; all answers right marks the book as finished.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.summary});
  final BookSummary summary;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<int?> _picked = List<int?>.filled(widget.summary.quiz.length, null);
  bool _checked = false;

  int get _score {
    var s = 0;
    for (var i = 0; i < widget.summary.quiz.length; i++) {
      if (_picked[i] == widget.summary.quiz[i].answer) s++;
    }
    return s;
  }

  bool get _allAnswered => !_picked.contains(null);

  Future<void> _check() async {
    setState(() => _checked = true);
    if (_score == widget.summary.quiz.length) {
      await AppScope.of(context).progress.markFinished(widget.summary.meta.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.summary.quiz;
    final color = widget.summary.meta.color;
    final passed = _checked && _score == quiz.length;
    return Scaffold(
      appBar: AppBar(title: Text('Quiz: ${widget.summary.meta.title}')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          for (var i = 0; i < quiz.length; i++) ...[
            Text(
              '${i + 1}. ${quiz[i].question}',
              style: Theme.of(context).textTheme.titleMedium!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            for (var o = 0; o < quiz[i].options.length; o++)
              _Option(
                text: quiz[i].options[o],
                selected: _picked[i] == o,
                state: !_checked
                    ? null
                    : o == quiz[i].answer
                    ? true
                    : (_picked[i] == o ? false : null),
                onTap: _checked ? null : () => setState(() => _picked[i] = o),
              ),
            const SizedBox(height: 18),
          ],
          if (!_checked)
            FilledButton(
              onPressed: _allAnswered ? _check : null,
              child: const Text('Check answers'),
            )
          else ...[
            Card(
              color: (passed ? Colors.green : Colors.orange).withValues(
                alpha: 0.12,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      passed ? Icons.emoji_events : Icons.refresh,
                      color: passed ? Colors.green : Colors.orange,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        passed
                            ? 'All ${quiz.length} correct. Book finished!'
                            : '$_score of ${quiz.length} correct. Review the key ideas and try again.',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (passed)
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: color),
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              )
            else
              OutlinedButton(
                onPressed: () => setState(() {
                  _checked = false;
                  _picked = List<int?>.filled(quiz.length, null);
                }),
                child: const Text('Try again'),
              ),
          ],
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.text,
    required this.selected,
    required this.state,
    required this.onTap,
  });

  final String text;
  final bool selected;

  /// null = neutral, true = correct answer, false = wrong pick.
  final bool? state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final border = state == true
        ? Colors.green
        : state == false
        ? Colors.red
        : selected
        ? scheme.primary
        : scheme.outlineVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: border,
              width: selected || state != null ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                state == true
                    ? Icons.check_circle
                    : state == false
                    ? Icons.cancel
                    : selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: border,
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(text)),
            ],
          ),
        ),
      ),
    );
  }
}
