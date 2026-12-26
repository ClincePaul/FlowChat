/// A run of text sharing one set of character formatting.
class DocTextRun {
  final String text;
  final bool bold;
  final bool italic;
  final double? fontSize; // in points; null = default

  const DocTextRun({
    required this.text,
    this.bold = false,
    this.italic = false,
    this.fontSize,
  });
}

/// One paragraph: runs plus a paragraph-level heading hint.
/// headingLevel: 0 = body text, 1..3 = Heading 1..3.
class DocParagraph {
  final List<DocTextRun> runs;
  final int headingLevel;

  const DocParagraph(this.runs, {this.headingLevel = 0});

  factory DocParagraph.plain(String text) =>
      DocParagraph([DocTextRun(text: text)]);

  String get text => runs.map((r) => r.text).join();

  bool get isBlank => text.trim().isEmpty;
}

typedef DocFormattedRows = List<DocParagraph>;