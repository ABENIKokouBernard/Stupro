class Phase {
  final int id;
  final String title;
  final String description;
  final int pointsPerQuestion;

  Phase({
    required this.id,
    required this.title,
    required this.description,
    required this.pointsPerQuestion,
  });

  factory Phase.fromJson(Map<String, dynamic> json) {
    return Phase(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      pointsPerQuestion: json['points_per_question'] ?? 0,
    );
  }
}
