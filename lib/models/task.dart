
import 'package:floor/floor.dart';

@entity
class Task {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String title;
  final String category;
  final String mobile;
  final int colorValue;
  final bool isDone;

  Task({
    this.id,
    required this.title,
    required this.category,
    required this.mobile,
    required this.colorValue,
    this.isDone = false,
  });

  Task copyWith({
    bool? isDone,
    String? title,
    String? category,
    String? mobile,
    int? colorValue,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      mobile: mobile ?? this.mobile,
      colorValue: colorValue ?? this.colorValue,
      isDone: isDone ?? this.isDone,
    );
  }
}
