import 'package:lessons3month/model/note_model.dart';

abstract class NoteRepository {
  String? getPrefsData();
  Future<void> savePrefsData(String data);

  Stream<List<NoteModelData>> watchAllData();
  Future<void> addNote(String title, String desc);
  Future<void> deleteNote(NoteModelData model);
  Future<void> updateNote(NoteModelData model);
}
