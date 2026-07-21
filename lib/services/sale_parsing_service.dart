import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sale_draft.dart';
import '../ui/common/app_config.dart';

class SaleParsingService {
  Future<SaleDraft> parseSaleFromText(String transcript) async {
    final apiKey = AppConfig.groqApiKey;

    print('[GPT] Parsing transcript: "$transcript"');

    if (apiKey.isEmpty) {
      print('[GPT] ERROR: GROQ_API_KEY is empty — falling back to demo draft');
      return _fallbackParse(transcript);
    }

    final uri = Uri.parse('https://api.groq.com/openai/v1/chat/completions');

    final systemPrompt = """
You are an expert AI sales assistant for Nigerian retail merchants.
Extract structured sale details from the user's spoken or written transcript.
The transcript may be in English, Nigerian Pidgin, Yoruba, Hausa, Igbo, or mixed language (e.g. "I sell 2 bags of rice for 50k transfer").

Respond strictly with a JSON object in this exact shape and no extra text or markdown wrappers:
{
  "itemName": string,
  "quantity": number,
  "unit": string,
  "totalPrice": number,
  "paymentMethod": "cash" | "transfer" | "pos" | "partial",
  "customerName": string | null,
  "amountPaid": number | null
}
""";

    try {
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': 'openai/gpt-oss-120b',
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': transcript},
          ],
          'temperature': 0.1,
          'response_format': {'type': 'json_object'},
        }),
      );

      print('[GPT] Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List<dynamic>?;
        if (choices != null && choices.isNotEmpty) {
          final content = choices[0]['message']['content'] as String;
          print('[GPT] Parsed JSON: $content');
          final jsonMap = jsonDecode(content) as Map<String, dynamic>;
          return SaleDraft.fromJson(jsonMap, rawTranscript: transcript);
        }
        print('[GPT] ERROR: Empty choices array in response');
        return _fallbackParse(transcript);
      } else {
        print('[GPT] ERROR status ${response.statusCode} body: ${response.body}');
        return _fallbackParse(transcript);
      }
    } catch (e) {
      print('[GPT] EXCEPTION: $e');
      return _fallbackParse(transcript);
    }
  }

  SaleDraft _fallbackParse(String transcript) {
    print('[GPT] Using fallback draft for transcript: "$transcript"');
    return SaleDraft(
      itemName: 'Milk (Box)',
      quantity: 2.0,
      unit: 'Box',
      totalPrice: 2500.0,
      paymentMethod: 'cash',
      customerName: null,
      amountPaid: null,
      rawTranscript: transcript,
    );
  }
}
