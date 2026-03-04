import '../data/local_db.dart';
import '../data/repository.dart';
import 'logger.dart';

class SyncEngine {
  final _repo = NotesRepository();

  Future<void> sync() async {
    for (var action in LocalDb.queue.values.toList()) {
      try {
        Logger.log("Processing ${action.id}");

        await _repo.pushToRemote(action);

        await action.delete();
        LocalDb.stats.put('success',
            (LocalDb.stats.get('success', defaultValue: 0)) + 1);

        Logger.log("Success → Queue: ${LocalDb.queue.length}");
      } catch (e) {
        if (action.retryCount == 0) {
          action.retryCount++;
          await action.save();
          await Future.delayed(const Duration(seconds: 2));
          Logger.log("Retrying ${action.id}");
        } else {
          LocalDb.stats.put('fail',
              (LocalDb.stats.get('fail', defaultValue: 0)) + 1);
          Logger.log("Failed ${action.id}");
        }
      }
    }
  }
}