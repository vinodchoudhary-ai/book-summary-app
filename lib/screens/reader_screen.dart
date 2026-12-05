import 'package:material_ui/material_ui.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../ads/ad_banner.dart';
import '../app_scope.dart';
import '../data/progress_store.dart';
import '../models/book.dart';
import '../models/content_language.dart';
import '../theme.dart';
import 'quote_card_screen.dart';
import 'paywall_screen.dart';
import 'quiz_screen.dart';

/// One page of the reader: the intro, a key idea, or the closing.
class ReaderSection {
  final String label;
  final String title;
  final List<String> paragraphs;
  final String? takeaway;
  final String? action;
  final ReaderLabels labels;

  const ReaderSection(
    this.label,
    this.title,
    this.paragraphs, {
    this.takeaway,
    this.action,
    required this.labels,
  });

  String get speakText => [
    title,
    ...paragraphs,
    if (takeaway != null) '${labels.takeaway}. $takeaway',
    if (action != null) '${labels.tryThis}. $action',
  ].join('\n');
}

List<ReaderSection> sectionsOf(BookSummary s) {
  final l = s.language.labels;
  final n = s.ideas.length;
  return [
    ReaderSection(l.intro, s.meta.title, [s.intro], labels: l),
    for (var i = 0; i < n; i++)
      ReaderSection(
        '${l.keyIdea} ${i + 1} ${l.of} $n',
        s.ideas[i].title,
        s.ideas[i].paragraphs,
        takeaway: s.ideas[i].takeaway,
        action: s.ideas[i].action,
        labels: l,
      ),
    ReaderSection(l.finalThoughts, l.puttingTogether, [s.closing], labels: l),
  ];
}

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({
    super.key,
    required this.summary,
    this.startSection,
    this.autoListen = false,
  });

  final BookSummary summary;

  /// Index of the key idea to open (0-based). Null = resume bookmark.
  final int? startSection;
  final bool autoListen;

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late final List<ReaderSection> _sections = sectionsOf(widget.summary);
  late PageController _pages;
  late ProgressStore _progress;
  final FlutterTts _tts = FlutterTts();
  int _page = 0;
  bool _fast = false;
  bool _listening = false;
  bool _initDone = false;

  /// The phone has no voice for this language (shown as a hint).
  bool voiceMissing = false;

  String get _id => widget.summary.meta.id;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initDone) return;
    _initDone = true;
    _progress = AppScope.of(context).progress;
    // Bookmark stores the page index of the reader (0 = intro).
    final start = widget.startSection != null
        ? widget.startSection! + 1
        : (_progress.bookmark(_id) ?? 0);
    _page = start.clamp(0, _sections.length - 1);
    _pages = PageController(initialPage: _page);
    _progress.recordReading();
    _setupTts();
  }

  Future<void> _setupTts() async {
    // Pick the voice for the summary's language (Hindi -> hi-IN, English
    // and Hinglish -> en-IN), falling back when the phone lacks it.
    final wanted = widget.summary.language.ttsLocale;
    try {
      final langs = await _tts.getLanguages;
      final have = langs is List ? langs.map((e) => '$e').toSet() : <String>{};
      final pick = [wanted, 'en-IN', 'en-US'].firstWhere(
        (l) =>
            have.isEmpty ||
            have.contains(l) ||
            have.contains(l.replaceAll('-', '_')),
        orElse: () => 'en-US',
      );
      await _tts.setLanguage(pick);
      voiceMissing = have.isNotEmpty && pick != wanted;
    } catch (_) {
      /* language list not available on every platform */
    }
    await _tts.setSpeechRate(_progress.speechRate);
    _tts.setCompletionHandler(_onSpoken);
    if (widget.autoListen) _toggleListen();
  }

  void _onSpoken() {
    if (!_listening || !mounted) return;
    if (_page < _sections.length - 1) {
      _pages.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
      // _onPageChanged speaks the next page.
    } else {
      setState(() => _listening = false);
    }
  }

  Future<void> _toggleListen() async {
    if (_listening) {
      await _tts.stop();
      setState(() => _listening = false);
    } else {
      setState(() => _listening = true);
      if (voiceMissing && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Your phone has no voice for this language. Install '
              'one in Settings > Text-to-speech (Google), then try again.',
            ),
          ),
        );
      }
      await _speakCurrent();
    }
  }

  Future<void> _speakCurrent() async {
    if (_isLocked(_page)) {
      await _tts.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }
    final s = _sections[_page];
    final text = _fast
        ? [
            s.title,
            if (s.takeaway != null) s.takeaway!,
            if (s.action != null) s.action!,
          ].join('\n')
        : s.speakText;
    await _tts.stop();
    await _tts.speak(text);
  }

  void _onPageChanged(int i) {
    setState(() => _page = i);
    _progress.setBookmark(_id, i);
    if (_listening) _speakCurrent();
  }

  @override
  void dispose() {
    _tts.stop();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.summary.meta;
    final isLast = _page == _sections.length - 1;
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            tooltip: 'Contents',
            icon: const Icon(Icons.list),
            onPressed: _showContents,
          ),
          IconButton(
            tooltip: 'Text size',
            icon: const Icon(Icons.format_size),
            onPressed: _showTextSize,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_page + 1) / _sections.length,
            color: book.color,
            minHeight: 4,
          ),
        ),
      ),
      body: PageView.builder(
        controller: _pages,
        itemCount: _sections.length,
        onPageChanged: _onPageChanged,
        itemBuilder: (context, i) => _isLocked(i)
            ? _LockedView(color: book.color)
            : _SectionView(
                section: _sections[i],
                fast: _fast,
                color: book.color,
                book: book,
                footer: i == _sections.length - 1 ? _finishFooter() : null,
              ),
      ),
      bottomNavigationBar: WithAdBanner(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Previous',
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _page == 0
                      ? null
                      : () => _pages.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        ),
                ),
                Expanded(
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('Full')),
                      ButtonSegment(value: true, label: Text('Fast')),
                    ],
                    selected: {_fast},
                    onSelectionChanged: (v) => setState(() => _fast = v.first),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  tooltip: _listening ? 'Stop listening' : 'Listen',
                  icon: Icon(_listening ? Icons.stop : Icons.headphones),
                  onPressed: _toggleListen,
                ),
                IconButton(
                  tooltip: 'Next',
                  icon: const Icon(Icons.chevron_right),
                  onPressed: isLast
                      ? null
                      : () => _pages.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Page i is locked when the book is premium, the user is not, and the
  /// page is past the free preview (intro + first ideas).
  bool _isLocked(int page) {
    final ent = AppScope.of(context).entitlements;
    return !ent.canRead(
      bookIsFree: widget.summary.meta.isFree,
      ideaIndex: page - 1,
    );
  }

  Widget _finishFooter() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 24),
      FilledButton.icon(
        icon: const Icon(Icons.quiz),
        label: const Text('Take the quiz to finish this book'),
        onPressed: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => QuizScreen(summary: widget.summary),
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(AppInfo.disclaimer, style: Theme.of(context).textTheme.bodySmall),
    ],
  );

  void _showContents() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => ListView(
        shrinkWrap: true,
        children: [
          for (var i = 0; i < _sections.length; i++)
            ListTile(
              selected: i == _page,
              title: Text(_sections[i].title),
              subtitle: Text(_sections[i].label),
              onTap: () {
                Navigator.pop(context);
                _pages.jumpToPage(i);
              },
            ),
        ],
      ),
    );
  }

  void _showTextSize() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => StatefulBuilder(
        builder: (context, setLocal) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Text size'),
              Slider(
                min: 0.85,
                max: 1.6,
                divisions: 15,
                value: _progress.textScale,
                label: '${(_progress.textScale * 100).round()}%',
                onChanged: (v) {
                  _progress.setTextScale(v);
                  setLocal(() {});
                },
              ),
              SwitchListTile(
                title: const Text('Dark mode'),
                value: _progress.darkMode,
                onChanged: (v) {
                  _progress.setDarkMode(v);
                  setLocal(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionView extends StatelessWidget {
  const _SectionView({
    required this.section,
    required this.fast,
    required this.color,
    required this.book,
    this.footer,
  });

  final BookMeta book;
  final ReaderSection section;
  final bool fast;
  final Color color;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final body = readingStyle(context);
    final showBody = !fast || section.takeaway == null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 40),
      children: [
        Text(
          section.label.toUpperCase(),
          style: Theme.of(context).textTheme.labelMedium!.copyWith(
            color: color,
            letterSpacing: 1.1,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          section.title,
          style: Theme.of(context).textTheme.headlineSmall!
              .copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),
        if (showBody)
          for (final p in section.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(p, style: body),
            ),
        if (section.takeaway != null)
          _Card(
            icon: Icons.lightbulb_outline,
            title: section.labels.takeaway,
            text: section.takeaway!,
            color: color,
            onShare: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => QuoteCardScreen(
                  book: book,
                  ideaTitle: section.title,
                  text: section.takeaway!,
                ),
              ),
            ),
          ),
        if (section.action != null)
          _Card(
            icon: Icons.task_alt,
            title: section.labels.tryThis,
            text: section.action!,
            color: color,
          ),
        ?footer,
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.icon,
    required this.title,
    required this.text,
    required this.color,
    this.onShare,
  });
  final IconData icon;
  final VoidCallback? onShare;
  final String title;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 6, bottom: 10),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.10),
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
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontWeight: FontWeight.w700, color: color),
              ),
            ),
            if (onShare != null)
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Share as a card',
                icon: Icon(Icons.share_outlined, size: 20, color: color),
                onPressed: onShare,
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(text, style: readingStyle(context).copyWith(fontSize: 16)),
      ],
    ),
  );
}

class _LockedView extends StatelessWidget {
  const _LockedView({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.workspace_premium, size: 56, color: color),
          const SizedBox(height: 12),
          Text(
            'The free preview ends here',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge!
                .copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text(
            'Get Premium to read the rest of this summary and every other book.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const PaywallScreen())),
            child: const Text('See Premium plans'),
          ),
        ],
      ),
    ),
  );
}
