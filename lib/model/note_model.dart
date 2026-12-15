
// Моделька - структура данных которая 
// описывается что сохраняется и или передается в базе данных
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'note_model.g.dart';

class NoteModel extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 10, max: 100)();
  TextColumn get description => text().nullable()();
}

@DriftDatabase(tables: [NoteModel])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  static final AppDatabase instance = AppDatabase();

  @override
  int get schemaVersion => 1;
}

// Подключение к хранилищу и определение места и названия хранилища
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, "geeks_db_note_model"));
    return NativeDatabase.createInBackground(file);
  });
}

