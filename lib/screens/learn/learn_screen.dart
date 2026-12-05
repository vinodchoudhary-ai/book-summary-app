import 'package:material_ui/material_ui.dart';

import '../../app_scope.dart';
import '../../learn/idea_pool.dart';
import '../../learn/learning_paths.dart';
import '../../learn/reminders.dart';
import '../../models/book.dart';
import '../../models/content_language.dart';
import 'daily_idea_screen.dart';
import 'flashcards_screen.dart';
import 'path_screen.dart';

/// "Learn" tab: idea of the day, reminder, flashcards and learning paths.
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnData {
  const _LearnData(this.pool, this.books, this.paths);
  final List<IdeaRef> pool;
  final List<BookMeta> books;
  final List<LearningPath> paths;
}

class _LearnScreenState extends State<LearnScreen> {
  Future<_LearnData>? _data;
  ContentLanguage? _lang;

  Future<_LearnData> _load(ContentLanguage lang) async {
    final library = AppScope.of(context).library;
    return _LearnData(
      await allIdeas(library, language: lang),
      await library.books(),
      await library.paths(),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lang = AppScope.of(context).progress.language;
    if (_data == null || lang != _lang) {
      _lang = lang;
      _data = _load(lang);
    }
  }

  Future<void> _toggleReminder(bool on) async {
    final scope = AppScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (on && Reminders.supported) {
      final ok = await Reminders.instance.requestPermission();
      if (!ok) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text(
              'Notifications are blocked. Turn them on for this app in '
              'your phone settings.',
            ),
          ),
        );
        return;
      }
    }
    await scope.progress.setReminder(on: on);
    await refreshReminders(scope.library, scope.progress);
  }

  Future<void> _pickTime() async {
    final scope = AppScope.of(context);
    final m = scope.progress.reminderMinutes;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    if (t == null) return;
    await scope.progress.setReminder(
      on: scope.progress.reminderOn,
      minutes: t.hour * 60 + t.minute,
    );
    await refreshReminders(scope.library, scope.progress);
  }

  @override
  Widget build(BuildContext context) {
    final progress = AppScope.of(context).progress;
    final theme = Theme.of(context);
    return SafeArea(
      child: FutureBuilder<_LearnData>(
        future: _data,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text('Could not load: ${snap.error}'));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final d = snap.data!;
          final today = ideaForDay(d.pool, DateTime.now());
          return ListenableBuilder(
            listenable: progress,
            builder: (context, _) {
              final cards = d.pool
                  .where((c) => progress.hasStarted(c.book.id))
                  .toList();
              final due = progress.flashcards.dueCards(cards).length;
              final m = progress.reminderMinutes;
              final time = TimeOfDay(
                hour: m ~/ 60,
                minute: m % 60,
              ).format(context);
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  Text(
                    'Learn',
                    style: theme.textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (today != null) _TodayCard(idea: today),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          secondary: const Icon(Icons.notifications_active),
                          title: const Text('Daily idea reminder'),
                          subtitle: Text(
                            progress.reminderOn
                                ? 'Every day at $time'
                                : 'A 5-minute idea, once a day',
                          ),
                          value: progress.reminderOn,
                          onChanged: _toggleReminder,
                        ),
                        if (progress.reminderOn)
                          ListTile(
                            leading: const Icon(Icons.schedule),
                            title: const Text('Reminder time'),
                            trailing: Text(time),
                            onTap: _pickTime,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.style),
                      title: const Text('Flashcards'),
                      subtitle: Text(
                        cards.isEmpty
                            ? 'Start reading a book and its key ideas '
                                  'become flashcards.'
                            : due == 0
                            ? 'All done for today. '
                                  '${progress.flashcards.mastered(cards)} of '
                                  '${cards.length} ideas learned.'
                            : '$due to review today',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      enabled: cards.isNotEmpty,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => FlashcardsScreen(cards: cards),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Learning paths',
                    style: theme.textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Finish every book in a path to earn a certificate.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final p in d.paths) _PathTile(path: p, books: d.books),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.idea});
  final IdeaRef idea;

  @override
  Widget build(BuildContext context) {
    final color = idea.book.color;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => DailyIdeaScreen(idea: idea)),
      ),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [color, Color.lerp(color, Colors.black, .35)!],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.wb_sunny_outlined, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  "TODAY'S 5-MINUTE IDEA",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              idea.idea.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              idea.idea.takeaway,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white70, height: 1.35),
            ),
            const SizedBox(height: 10),
            Text(
              'From ${idea.book.title}  ·  Tap to read',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _PathTile extends StatelessWidget {
  const _PathTile({required this.path, required this.books});
  final LearningPath path;
  final List<BookMeta> books;

  @override
  Widget build(BuildContext context) {
    final progress = AppScope.of(context).progress;
    final done = path.finishedCount(progress.isFinished);
    final total = path.bookIds.length;
    final earned = path.earned(books, progress.isFinished);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(earned ? Icons.workspace_premium : Icons.route),
        ),
        title: Text(path.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            LinearProgressIndicator(value: total == 0 ? 0 : done / total),
            const SizedBox(height: 4),
            Text(
              earned ? 'Certificate earned' : '$done of $total books finished',
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => PathScreen(path: path, books: books),
          ),
        ),
      ),
    );
  }
}
