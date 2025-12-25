import 'package:catatan/helper/database_helper.dart';
import 'package:catatan/model/note_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isUserWantAddNote = false;

  final titleController = TextEditingController();
  final noteController = TextEditingController();

  List<NoteModel> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final data = await DatabaseHelper.instance.getAll();
    setState(() {
      notes = data;
    });
  }

  Future<void> addNote() async {
    if (titleController.text.isEmpty ||
        noteController.text.isEmpty) return;

    await DatabaseHelper.instance.insert(
      NoteModel(
        title: titleController.text,
        note: noteController.text,
      ),
    );

    titleController.clear();
    noteController.clear();

    setState(() {
      isUserWantAddNote = false;
    });

    loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (isUserWantAddNote)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: titleController,
                        decoration:
                            const InputDecoration(labelText: 'Judul'),
                      ),
                      TextField(
                        controller: noteController,
                        decoration:
                            const InputDecoration(labelText: 'Catatan'),
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: addNote,
                        child: const Text('Simpan'),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10),
            Expanded(
              child: notes.isEmpty
                  ? const Center(child: Text('Belum ada catatan'))
                  : ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];
                        return Card(
                          child: ListTile(
                            title: Text(note.title),
                            subtitle: Text(note.note),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                await DatabaseHelper.instance
                                    .delete(note.id!);
                                loadNotes();
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor:
            isUserWantAddNote ? Colors.red : Colors.teal,
        onPressed: () {
          setState(() {
            isUserWantAddNote = !isUserWantAddNote;
          });
        },
        child: Icon(
          isUserWantAddNote ? Icons.close : Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
