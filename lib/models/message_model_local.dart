class Message {
  final String text;
  final bool isUser;

  Message({
    required this.text,
    required this.isUser,
  });
}

class BotResponse {
  final String answer;
  final bool status;

  BotResponse({
    required this.answer,
    this.status = true,
  });

  factory BotResponse.fromJson(Map<String, dynamic> json) {
    return BotResponse(
      answer: (json['answer'] ?? json['response'] ?? json['message'] ?? 'Tidak ada jawaban.').toString(),
      // Gunakan ?? false agar tidak pernah null
      status: json['status'] is bool ? json['status'] : false,
    );
  }
}