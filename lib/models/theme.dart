class ThemeModel {
  final int id;
  final int phaseId;
  final String title;
  final String description;

  ThemeModel({
    required this.id,
    required this.phaseId,
    required this.title,
    required this.description,
  });

  factory ThemeModel.fromJson(Map<String, dynamic> json) {
    return ThemeModel(
      id: json['id'],
      phaseId: json['phase_id'],
      title: json['title'],
      description: json['description'] ?? '',
    );
  }
}
