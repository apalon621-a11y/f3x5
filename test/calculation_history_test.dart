import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lessons3month/model/data_source.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/model/prefs/shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('calculation history is stored in Drift', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = SharedPrefs(await SharedPreferences.getInstance());
    final database = AppDatabase(NativeDatabase.memory());
    final dataSource = DataSourceImpl(prefs, database);

    await dataSource.addCalculation('2 + 2', '4');
    final history = await dataSource.watchCalculationHistory().first;

    expect(history, hasLength(1));
    expect(history.single.expression, '2 + 2');
    expect(history.single.result, '4');

    await database.close();
  });
}
