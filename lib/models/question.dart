import 'option.dart';

class Question {
  final int id;
  final int themeId;
  final String text;
  final bool multiple;
  final int order;
  final bool answered;
  final List<Option> options;

  Question({
    required this.id,
    required this.themeId,
    required this.text,
    required this.multiple,
    required this.order,
    required this.answered,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      themeId: json['theme_id'],
      text: json['text'],
      multiple: json['multiple'] ?? false,
      order: json['order'] ?? 0,
      answered: json['answered'] ?? false,
      options: (json['options'] as List<dynamic>)
          .map((o) => Option.fromJson(o))
          .toList(),
    );
  }
}
