import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get openAiApiKey => dotenv.env['OPENAI_API_KEY'] ?? '';
  static String get resendApiKey => dotenv.env['RESEND_API_KEY'] ?? '';
  static String get groqApiKey => dotenv.env['GROQ_API_KEY'] ?? '';
  static String get monnifyBaseUrl =>
      dotenv.env['MONNIFY_BASE_URL'] ?? 'https://sandbox.monnify.com';
  static String get monnifyApiKey => dotenv.env['MONNIFY_API_KEY'] ?? '';
  static String get monnifySecretKey => dotenv.env['MONNIFY_SECRET_KEY'] ?? '';
  static String get monnifyContractCode =>
      dotenv.env['MONNIFY_CONTRACT_CODE'] ?? '2445150518';
}
