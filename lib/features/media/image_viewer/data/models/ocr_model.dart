enum OcrBlockType {
  heading,
  paragraph,
}

class OcrBlock {
  final String text;
  final OcrBlockType type;

  const OcrBlock({
    required this.text,
    required this.type,
  });
}

class OcrDocument {
  final List<OcrBlock> blocks;

  const OcrDocument({
    required this.blocks,
  });

  bool get isEmpty => blocks.isEmpty;

  String get plainText {
    return blocks
        .map((block) => block.text)
        .join('\n\n');
  }
}
