import 'package:lessons3month/model/data_source.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/viewmodel/repo/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  final DataSource _dataSource;

  NoteRepositoryImpl(this._dataSource);

  @override
  String? getPrefsData() {
    return _dataSource.getPrefsData();
  }

  @override
  Future<void> savePrefsData(String data) => _dataSource.savePrefsData(data);

  @override
  Future<void> addNote(String title, String desc) async {
    final t = title.trim();
    if (t.isEmpty) throw ArgumentError("Title не может быть пустым");
    await _dataSource.addNote(title, desc);
  }

  @override
  Future<void> deleteNote(NoteModelData model) => _dataSource.deleteNote(model);

  @override
  Future<void> updateNote(NoteModelData model) => _dataSource.updateNote(model);

  @override
  Stream<List<NoteModelData>> watchAllData() => _dataSource.watchAllData();
}
