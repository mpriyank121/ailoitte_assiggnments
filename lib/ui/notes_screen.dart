import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notes_provider.dart';
import '../data/local_db.dart';

class NotesScreen extends ConsumerWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(notesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Offline Notes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () => ref.read(notesProvider.notifier).sync(),
          )
        ],
      ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final controller = TextEditingController();

            final text = await showDialog<String>(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text("Add Note"),
                  content: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Enter note",
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.pop(context, controller.text.trim()),
                      child: const Text("Save"),
                    ),
                  ],
                );
              },
            );

            if (text != null && text.isNotEmpty) {
              ref.read(notesProvider.notifier).add(text);
            }
          },
          child: const Icon(Icons.add),
        ),
      body: Column(
        children: [
          Text("Queue: ${LocalDb.queue.length}"),
          Text("Success: ${LocalDb.stats.get('success', defaultValue: 0)}"),
          Text("Fail: ${LocalDb.stats.get('fail', defaultValue: 0)}"),
          Expanded(
            child: ListView(
              children: notes.map((n) {
                return ListTile(
                  title: Text(n.content),
                  trailing: IconButton(
                    icon: Icon(
                      n.liked ? Icons.favorite : Icons.favorite_border,
                    ),
                    onPressed: () =>
                        ref.read(notesProvider.notifier).like(n),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}