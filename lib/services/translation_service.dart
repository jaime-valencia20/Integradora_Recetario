import 'package:translator/translator.dart';

class TranslationService {
  final _translator = GoogleTranslator();
  static const _maxChunkLength = 900;

  Future<String> toSpanish(String text) async {
    if (text.trim().isEmpty) return text;

    final translatedChunks = <String>[];
    for (final chunk in _splitText(text)) {
      final result = await _translator.translate(chunk, from: 'auto', to: 'es');
      translatedChunks.add(result.text);
    }
    return translatedChunks.join();
  }

  List<String> _splitText(String text) {
    final chunks = <String>[];
    var remaining = text;

    while (remaining.length > _maxChunkLength) {
      var splitAt = remaining.lastIndexOf('\n', _maxChunkLength);
      if (splitAt <= 0) {
        splitAt = remaining.lastIndexOf(' ', _maxChunkLength);
      }
      if (splitAt <= 0) splitAt = _maxChunkLength;

      chunks.add(remaining.substring(0, splitAt));
      remaining = remaining.substring(splitAt);
    }

    chunks.add(remaining);
    return chunks;
  }
}