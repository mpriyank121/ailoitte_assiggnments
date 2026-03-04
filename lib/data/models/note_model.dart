import 'package:hive/hive.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {

  @HiveField(0)
  String id;

  @HiveField(1)
  String content;

  @HiveField(2)
  bool liked;

  @HiveField(3)
  DateTime updatedAt;

  @HiveField(4)
  bool isDirty;

  Note({
    required this.id,
    required this.content,
    required this.updatedAt,
    this.liked = false,
    this.isDirty = false,
  });
}