import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../data/progress_store.dart';
import '../models/book.dart';

/// Shows one word at a time at a chosen speed, with the focus letter
/// highlighted so the eye stays still.
class SpeedReaderScreen extends StatefulWidget {
  const SpeedReaderScreen({super.key, required this.summary});
  final BookSummary summary;

  @override
  State<SpeedReaderScreen> createState() => _SpeedReaderScreenState();
}

class _SpeedReaderScreenState extends State<SpeedReaderScreen> {
  late final List<String> _words = widget.summary.allWords;
  late ProgressStore _progress;
  Timer? _timer;
  int _index = 0;
  int _wpm = 300;
  bool _playing = false;
  bool _init = false;

  String get _key =>
      '${widget.summary.meta.id}${widget.summary.language.fileSuffix}';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_init) return;
    _init = true;
    _progress = AppScope.of(context).progress;
    _wpm = _progress.wpm;
    _index = _progress
        .speedPosition(_key)
        .clamp(0, _words.isEmpty ? 0 : _words.length - 1);
    _progress.recordReading();
  }

  Duration _delayFor(String word) {
    final base = 60000 / _wpm;
    var factor = 1.0;
    if (RegExp(r'[.!?]$').hasMatch(word)) {
      factor = 2.2;
    } else if (RegExp(r'[,;:]$').hasMatch(word)) {
      factor = 1.5;
    } else if (word.length > 9) {
      factor = 1.3;
    }
    return Duration(milliseconds: (base * factor).round());
  }

  void _play() {
    if (_index >= _words.length - 1) _index = 0;
    setState(() => _playing = true);
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(_delayFor(_words[_index]), () {
      if (!mounted || !_playing) return;
      if (_index >= _words.length - 1) {
        _pause();
        return;
      }
      setState(() => _index++);
      _schedule();
    });
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _playing = false);
    _progress.setSpeedPosition(_key, _index);
  }

  void _jump(int delta) {
    setState(() => _index = (_index + delta).clamp(0, _words.length - 1));
    _progress.setSpeedPosition(_key, _index);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _progress.setSpeedPosition(_key, _index);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.summary.meta.color;
    final word = _words.isEmpty ? '' : _words[_index];
    final remaining = _words.length - _index;
    final minsLeft = (remaining / _wpm).ceil();
    return Scaffold(
      appBar: AppBar(title: const Text('Speed read')),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(
              value: _words.isEmpty ? 0 : (_index + 1) / _words.length,
              color: color,
            ),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _playing ? _pause : _play,
                child: Center(
                  child: _FocusWord(word: word, color: color),
                ),
              ),
            ),
            Text('$_wpm words per minute · about $minsLeft min left'),
            Slider(
              min: 100,
              max: 800,
              divisions: 14,
              value: _wpm.toDouble(),
              label: '$_wpm wpm',
              onChanged: (v) {
                setState(() => _wpm = v.round());
                _progress.setWpm(_wpm);
              },
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    tooltip: 'Back 10 words',
                    icon: const Icon(Icons.replay_10),
                    onPressed: () => _jump(-10),
                  ),
                  const SizedBox(width: 16),
                  IconButton.filled(
                    iconSize: 40,
                    tooltip: _playing ? 'Pause' : 'Play',
                    icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                    onPressed: _playing ? _pause : _play,
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    tooltip: 'Forward 10 words',
                    icon: const Icon(Icons.forward_10),
                    onPressed: () => _jump(10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Splits a word around its focus letter (about a third of the way in).
int focusIndex(String word) {
  final len = word.length;
  if (len <= 1) return 0;
  if (len <= 5) return 1;
  if (len <= 9) return 2;
  if (len <= 13) return 3;
  return 4;
}

class _FocusWord extends StatelessWidget {
  const _FocusWord({required this.word, required this.color});
  final String word;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.displaySmall!
        .copyWith(fontWeight: FontWeight.w600, fontFamily: 'monospace');
    if (word.isEmpty) return const SizedBox.shrink();
    final f = focusIndex(word);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 2, height: 14, color: color),
        const SizedBox(height: 6),
        FittedBox(
          child: RichText(
            text: TextSpan(
              style: style,
              children: [
                TextSpan(text: word.substring(0, f)),
                TextSpan(
                  text: word[f],
                  style: TextStyle(color: color),
                ),
                TextSpan(text: word.substring(f + 1)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Container(width: 2, height: 14, color: color),
      ],
    );
  }
}
