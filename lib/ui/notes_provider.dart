import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/local_db.dart';
import '../data/models/note_model.dart';
import '../data/repository.dart';
import '../core/sync_engine.dart';

final notesProvider = StateNotifierProvider<NotesNotifier, List<Note>>(
      (ref) => NotesNotifier(),
);

class NotesNotifier extends StateNotifier<List<Note>> {
  NotesNotifier() : super(LocalDb.notes.values.toList());

  final _repo = NotesRepository();
  final _sync = SyncEngine();

  void refresh() {
    state = LocalDb.notes.values.toList();
  }

  Future<void> add(String text) async {
    await _repo.addNote(text);
    refresh();
  }

  Future<void> like(Note n) async {
    await _repo.toggleLike(n);
    refresh();
  }

  Future<void> sync() async {
    await _sync.sync();
    refresh();
  }
}