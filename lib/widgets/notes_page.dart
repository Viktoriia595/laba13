import 'package:flutter/material.dart';
import '../model/note.dart';
import '../repo/notes_repository.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _repo = NotesRepository();

  List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await _repo.getNotes();
    setState(() => _notes = notes);
  }

  Future<void> _addNote() async {
    if (!_formKey.currentState!.validate()) return;

    final note = Note(
      text: _controller.text,
      date: DateTime.now().toString(),
    );

    await _repo.addNote(note);
    _controller.clear();
    _loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Demo Home Page')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _controller,
                      validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Value is required' : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _addNote,
                    child: const Text('Add'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (_, index) {
                  final note = _notes[index];
                  final date = DateTime.parse(note.date);

                  return Card(
                    child: ListTile(
                      title: Text(note.text),
                      subtitle: Text(
                        '${date.day}.${date.month}.${date.year}, '
                            '${date.hour}:${date.minute}:${date.second}',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
