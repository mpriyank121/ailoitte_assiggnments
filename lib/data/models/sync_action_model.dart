import 'package:hive/hive.dart';
part 'sync_action_model.g.dart'; // This file must exist!
@HiveType(typeId: 1)
class SyncAction extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String noteId;

  @HiveField(2)
  String type;

  @HiveField(3)
  Map payload;

  @HiveField(4)
  String idempotencyKey;

  @HiveField(5)
  int retryCount;

  SyncAction({
    required this.id,
    required this.noteId,
    required this.type,
    required this.payload,
    required this.idempotencyKey,
    this.retryCount = 0,
  });
}