import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OCRService {
  late final TextRecognizer _textRecognizer;

  OCRService() {
    _textRecognizer = TextRecognizer(script: TextRecognitionScript.chinese);
  }

  Future<String> recognizeText(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    
    try {
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);
      
      final StringBuffer buffer = StringBuffer();
      
      for (final block in recognizedText.blocks) {
        buffer.writeln(block.text);
        buffer.writeln();
      }
      
      String result = buffer.toString().trim();
      
      if (result.isEmpty) {
        return '未能识别到文字';
      }
      
      return result;
    } catch (e) {
      throw Exception('文字识别失败: $e');
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}
