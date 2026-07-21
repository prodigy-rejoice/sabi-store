import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../ui/common/app_config.dart';

class VoiceTranscriptionService {
  Future<String> transcribeAudio(File audioFile) async {
    if (!audioFile.existsSync()) {
      print('[Whisper] ERROR: Audio file does not exist at ${audioFile.path}');
      throw Exception('Audio file does not exist');
    }

    print('[Whisper] Audio file size: ${audioFile.lengthSync()} bytes');

    final apiKey = AppConfig.groqApiKey;
    if (apiKey.isEmpty) {
      print('[Whisper] ERROR: GROQ_API_KEY is empty');
      throw Exception('GROQ_API_KEY is not configured');
    }

    final uri = Uri.parse('https://api.groq.com/openai/v1/audio/transcriptions');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $apiKey'
      ..fields['model'] = 'whisper-large-v3'
      ..files.add(await http.MultipartFile.fromPath('file', audioFile.path));

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print('[Whisper] Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final text = data['text'] as String? ?? '';
        print('[Whisper] Transcript: "$text"');
        if (text.trim().isEmpty) {
          throw Exception('Transcription returned empty text');
        }
        return text.trim();
      } else {
        print('[Whisper] ERROR body: ${response.body}');
        throw Exception('Whisper API error: ${response.statusCode} — ${response.body}');
      }
    } catch (e) {
      print('[Whisper] EXCEPTION: $e');
      rethrow;
    }
  }
}
