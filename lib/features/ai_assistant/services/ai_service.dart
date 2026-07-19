class AIService {
  Future<String> sendMessage(String prompt) async {
    await Future.delayed(const Duration(seconds: 1));

    return "AI response will appear here.";
  }
}