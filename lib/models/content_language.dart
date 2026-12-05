/// Languages a summary can be written in.
enum ContentLanguage {
  en('en', 'English', 'en-IN'),
  hi('hi', 'हिंदी', 'hi-IN'),
  hinglish('hinglish', 'Hinglish', 'en-IN');

  const ContentLanguage(this.code, this.label, this.ttsLocale);

  /// Code used in file names: `<id>.json` (English) or `<id>.<code>.json`.
  final String code;
  final String label;

  /// Voice for read-aloud. Hinglish is written in Roman letters, which an
  /// Indian English voice reads more naturally than a Hindi voice.
  final String ttsLocale;

  static ContentLanguage fromCode(String? code) =>
      values.firstWhere((l) => l.code == code, orElse: () => en);

  /// Compact label for lists.
  String get shortLabel => this == en ? 'EN' : label;

  String get fileSuffix => this == en ? '' : '.$code';

  ReaderLabels get labels => switch (this) {
    en => const ReaderLabels(
      intro: 'Introduction',
      keyIdea: 'Key idea',
      of: 'of',
      finalThoughts: 'Final thoughts',
      puttingTogether: 'Putting it together',
      takeaway: 'Key takeaway',
      tryThis: 'Try this',
    ),
    hi => const ReaderLabels(
      intro: 'परिचय',
      keyIdea: 'मुख्य विचार',
      of: '/',
      finalThoughts: 'अंत में',
      puttingTogether: 'सब कुछ एक साथ',
      takeaway: 'मुख्य सीख',
      tryThis: 'आज ही आज़माएँ',
    ),
    hinglish => const ReaderLabels(
      intro: 'Introduction',
      keyIdea: 'Key idea',
      of: 'of',
      finalThoughts: 'Final thoughts',
      puttingTogether: 'Sab ek saath',
      takeaway: 'Key takeaway',
      tryThis: 'Aaj hi try karein',
    ),
  };
}

class ReaderLabels {
  const ReaderLabels({
    required this.intro,
    required this.keyIdea,
    required this.of,
    required this.finalThoughts,
    required this.puttingTogether,
    required this.takeaway,
    required this.tryThis,
  });

  final String intro;
  final String keyIdea;
  final String of;
  final String finalThoughts;
  final String puttingTogether;
  final String takeaway;
  final String tryThis;
}
