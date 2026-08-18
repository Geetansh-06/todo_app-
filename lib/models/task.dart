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
    required this.mobile,
    required this.category,
    required this.colorValue,
    this.isDone = false,
  });

  Task copyWith({bool? isDone}) {
    return Task(
      id: id,
      title: title,

      mobile: mobile,
      category: category,
      colorValue: colorValue,
      isDone: isDone ?? this.isDone,    //null aware operator
    );
  }
}