import '../model/note.dart';
import '../service/db.dart';

class NotesRepository {
  Future<List<Note>> getNotes() async {
    final db = await DBService.database;
    final result = await db.query(
      'notes',
      orderBy: 'id DESC',
    );

    return result.map((e) => Note.fromMap(e)).toList();
  }

  Future<void> addNote(Note note) async {
    final db = await DBService.database;
    await db.insert('notes', note.toMap());
  }
}
