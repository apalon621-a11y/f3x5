import 'package:drift/drift.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/model/prefs/shared_prefs.dart';

abstract class DataSource {
  String? getPrefsData();
  Future<void> savePrefsData(String data);
  Stream<List<NoteModelData>> watchAllData();
  Stream<List<CalculationHistoryData>> watchCalculationHistory();
  Future<void> addNote(String title, String desc);
  Future<void> addCalculation(String expression, String result);
  Future<void> deleteNote(NoteModelData model);
  Future<void> updateNote(NoteModelData model);
}

class DataSourceImpl implements DataSource {
  final SharedPrefs _sharedPrefs;
  final AppDatabase _db;

  DataSourceImpl(this._sharedPrefs, this._db);

  @override
  String? getPrefsData() {
    return _sharedPrefs.getData();
  }

  @override
  Future<void> savePrefsData(String data) => _sharedPrefs.saveData(data);

  @override
  Future<void> addNote(String title, String desc) => _db
      .into(_db.noteModel)
      .insert(
        NoteModelCompanion.insert(title: title, description: Value(desc)),
      );

  @override
  Future<void> deleteNote(NoteModelData model) =>
      (_db.delete(_db.noteModel)..where((t) => t.id.equals(model.id))).go();

  @override
  Future<void> updateNote(NoteModelData model) =>
      (_db.update(_db.noteModel)..where((t) => t.id.equals(model.id))).write(
        NoteModelCompanion(
          title: Value(model.title),
          description: Value(model.description),
        ),
      );

  @override
  Stream<List<NoteModelData>> watchAllData() => (_db.select(
    _db.noteModel,
  )..orderBy([(t) => OrderingTerm.desc(t.id)])).watch();

  @override
  Stream<List<CalculationHistoryData>> watchCalculationHistory() =>
      (_db.select(_db.calculationHistory)..orderBy([
            (t) => OrderingTerm.desc(t.createdAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
          .watch();

  @override
  Future<void> addCalculation(String expression, String result) => _db
      .into(_db.calculationHistory)
      .insert(
        CalculationHistoryCompanion.insert(
          expression: expression,
          result: result,
        ),
      );
}
