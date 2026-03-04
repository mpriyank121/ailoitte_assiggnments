import 'package:hive_flutter/hive_flutter.dart';
import 'models/note_model.dart';
import 'models/sync_action_model.dart';


class LocalDb {
  static late Box<Note> notes;
  static late Box<SyncAction> queue;
  static late Box stats;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NoteAdapter());
    Hive.registerAdapter(SyncActionAdapter());

    notes = await Hive.openBox<Note>('notes');
    queue = await Hive.openBox<SyncAction>('queue');
    stats = await Hive.openBox('stats');
  }
}