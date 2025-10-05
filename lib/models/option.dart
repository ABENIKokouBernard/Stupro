class Option {
  final int id;
  final int questionId;
  final String text;

  Option({required this.id, required this.questionId, required this.text});

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      id: json['id'],
      questionId: json['question_id'],
      text: json['text'],
    );
  }
}
