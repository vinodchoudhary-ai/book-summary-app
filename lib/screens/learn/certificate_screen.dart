import 'package:material_ui/material_ui.dart';

import '../../app_scope.dart';
import '../../learn/learning_paths.dart';
import '../../theme.dart';
import '../../widgets/share_image.dart';

/// A certificate of completion for a learning path, shareable as an image.
/// It is a personal achievement card, not an academic qualification.
class CertificateScreen extends StatefulWidget {
  const CertificateScreen({super.key, required this.path});
  final LearningPath path;

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  final _key = GlobalKey();
  late final TextEditingController _name;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _name = TextEditingController(
      text: AppScope.of(context).progress.certificateName,
    );
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final date = '${now.day} ${months[now.month - 1]} ${now.year}';
    final name = _name.text.trim().isEmpty ? 'Your name' : _name.text.trim();
    const gold = Color(0xFFB8860B);
    return Scaffold(
      appBar: AppBar(title: const Text('Your certificate')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Name to print on the certificate',
              border: OutlineInputBorder(),
            ),
            onChanged: (v) {
              AppScope.of(context).progress.setCertificateName(v);
              setState(() {});
            },
          ),
          const SizedBox(height: 16),
          RepaintBoundary(
            key: _key,
            child: AspectRatio(
              aspectRatio: 1.414,
              child: Container(
                color: const Color(0xFFFFFBF0),
                padding: const EdgeInsets.all(10),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: gold, width: 3),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: FittedBox(
                    child: SizedBox(
                      width: 420,
                      height: 270,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Icon(
                            Icons.workspace_premium,
                            color: gold,
                            size: 40,
                          ),
                          const Text(
                            'CERTIFICATE OF COMPLETION',
                            style: TextStyle(
                              letterSpacing: 3,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF3F3A2E),
                            ),
                          ),
                          const Text(
                            'This is to celebrate that',
                            style: TextStyle(color: Color(0xFF6B6455)),
                          ),
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          Text(
                            'finished every book in the learning path\n'
                            '"${widget.path.title}"',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Color(0xFF3F3A2E)),
                          ),
                          Text(
                            '${widget.path.bookIds.length} books · '
                            'all quizzes passed · $date',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B6455),
                            ),
                          ),
                          const Text(
                            AppInfo.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: gold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => shareWidgetAsImage(
              context,
              boundaryKey: _key,
              fileName: 'certificate-${widget.path.id}.png',
              text: 'I finished "${widget.path.title}" on ${AppInfo.name}!',
            ),
            icon: const Icon(Icons.share),
            label: const Text('Share certificate'),
          ),
          const SizedBox(height: 8),
          Text(
            'A personal achievement card from ${AppInfo.name}. It is not an '
            'academic or professional qualification.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
