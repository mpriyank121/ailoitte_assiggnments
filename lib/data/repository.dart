import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'local_db.dart';
import '../core/logger.dart';
import 'package:uuid/uuid.dart';

import 'models/note_model.dart';
import 'models/sync_action_model.dart';

class NotesRepository {
  final _fire = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Future<void> addNote(String content) async {
    if (Random().nextBool()) {
      throw Exception("Simulated transient error");
    }
    final id = _uuid.v4();
    final note = Note(
      id: id,
      content: content,
      updatedAt: DateTime.now(),
      isDirty: true,
    );

    await LocalDb.notes.put(id, note);

    await LocalDb.queue.add(
      SyncAction(
        id: _uuid.v4(),
        noteId: id,
        type: 'add',
        payload: {
          'content': content,
          'updatedAt': note.updatedAt.toIso8601String(),
        },
        idempotencyKey: '${id}_${note.updatedAt.millisecondsSinceEpoch}',
      ),
    );

    Logger.log("Queued addNote → ${LocalDb.queue.length}");
  }

  Future<void> toggleLike(Note note) async {
    note.liked = !note.liked;
    note.updatedAt = DateTime.now();
    note.isDirty = true;
    await note.save();

    await LocalDb.queue.add(
      SyncAction(
        id: _uuid.v4(),
        noteId: note.id,
        type: 'update',
        payload: {
          'liked': note.liked,
          'updatedAt': note.updatedAt.toIso8601String(),
        },
        idempotencyKey:
        '${note.id}_${note.updatedAt.millisecondsSinceEpoch}',
      ),
    );
  }

  Future<void> pushToRemote(SyncAction action) async {
    final doc = _fire.collection('notes').doc(action.noteId);

    await doc.set({
      ...action.payload,
      'lastKey': action.idempotencyKey,
    }, SetOptions(merge: true));
  }

}