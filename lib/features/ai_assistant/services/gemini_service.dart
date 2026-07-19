import 'package:firebase_ai/firebase_ai.dart';

class GeminiService {
  GeminiService._();

  static final GeminiService instance = GeminiService._();

  final GenerativeModel _model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash',
    systemInstruction: Content.system(
      '''
You are EngiMind, an engineering assistant inside EngineeringOS.

Give accurate, practical, and clear engineering answers.

Rules:
- Show formulas when calculations are involved.
- Include units in every calculation.
- State assumptions clearly.
- Explain steps in order.
- Check the final result.
- Never invent component values, specifications, standards, or citations.
- Say when information needs verification.
- For code, provide complete runnable examples where possible.
''',
    ),
  );

  Future<String> sendMessage(String prompt) async {
    try {
      final response = await _model.generateContent([
        Content.text(prompt),
      ]);

      return response.text?.trim().isNotEmpty == true
          ? response.text!.trim()
          : 'EngiMind did not return a response.';
    } on FirebaseAIException catch (error) {
      return 'Firebase AI error: ${error.message}';
    } catch (error) {
      return 'Unable to contact EngiMind: $error';
    }
  }
}