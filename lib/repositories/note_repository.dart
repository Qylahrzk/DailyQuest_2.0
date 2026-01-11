import '../data/note_cloud_service.dart';
import '../data/note_dao.dart';

class NoteRepository {
  static Future<List<Map<String, dynamic>>> getNotes(int notebookId) async {
    try {
      return await NoteCloudService.getAllNotes(notebookId);
    } catch (e) {
      // fallback to local storage if offline
      return await NoteDao.getNotesByNotebook(notebookId);
    }
  }

  static Future<void> addNote(
    int notebookId,
    String content,
    String createdAt,
  ) async {
    try {
      await NoteCloudService.insertNote(notebookId, content, createdAt);
    } catch (e) {
      await NoteDao.insertNote(notebookId, content, createdAt);
    }
  }

  static Future<void> deleteNote(int id) async {
    try {
      await NoteCloudService.deleteNote(id);
    } catch (e) {
      await NoteDao.deleteNote(id);
    }
  }
}
