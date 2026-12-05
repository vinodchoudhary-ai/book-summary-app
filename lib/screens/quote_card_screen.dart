import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../theme.dart';
import '../widgets/share_image.dart';

/// A square, shareable card with one takeaway in our own words.
/// No book cover or author photo, only the title and author as text.
class QuoteCardScreen extends StatefulWidget {
  const QuoteCardScreen({
    super.key,
    required this.book,
    required this.ideaTitle,
    required this.text,
  });

  final BookMeta book;
  final String ideaTitle;
  final String text;

  @override
  State<QuoteCardScreen> createState() => _QuoteCardScreenState();
}

class _QuoteCardScreenState extends State<QuoteCardScreen> {
  final _key = GlobalKey();
  int _style = 0;
  bool _sharing = false;

  List<Color> get _colors => switch (_style) {
    0 => [widget.book.color, Color.lerp(widget.book.color, Colors.black, .45)!],
    1 => [const Color(0xFF1F2937), const Color(0xFF111827)],
    _ => [const Color(0xFFFFF7E6), const Color(0xFFFDE68A)],
  };

  Color get _ink => _style == 2 ? const Color(0xFF1F2937) : Colors.white;

  Future<void> _share() async {
    setState(() => _sharing = true);
    try {
      await shareWidgetAsImage(
        context,
        boundaryKey: _key,
        fileName: '${widget.book.id}-idea.png',
        text:
            '"${widget.text}" (an idea from ${widget.book.title}, '
            'in simple words by ${AppInfo.name})',
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share this idea')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RepaintBoundary(
            key: _key,
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _colors,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.format_quote_rounded, color: _ink, size: 40),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: SizedBox(
                            width: 300,
                            child: Text(
                              widget.text,
                              style: TextStyle(
                                color: _ink,
                                fontSize: 24,
                                height: 1.35,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.ideaTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _ink.withValues(alpha: .85),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.book.title} · ${widget.book.author}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _ink.withValues(alpha: .7),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.menu_book_rounded, color: _ink, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          AppInfo.name,
                          style: TextStyle(
                            color: _ink,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Book colour')),
                ButtonSegment(value: 1, label: Text('Dark')),
                ButtonSegment(value: 2, label: Text('Light')),
              ],
              selected: {_style},
              onSelectionChanged: (s) => setState(() => _style = s.first),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _sharing ? null : _share,
            icon: const Icon(Icons.share),
            label: const Text('Share to WhatsApp or anywhere'),
          ),
          const SizedBox(height: 8),
          Text(
            'The card uses our own simple wording of the idea, '
            'not text copied from the book.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
