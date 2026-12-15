import 'package:lessons3month/model/data_source.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/viewmodel/repo/calculation_repository.dart';

class CalculationRepositoryImpl implements CalculationRepository {
  final DataSource _dataSource;

  CalculationRepositoryImpl(this._dataSource);

  @override
  Stream<List<CalculationHistoryData>> watchHistory() =>
      _dataSource.watchCalculationHistory();

  @override
  Future<void> addCalculation(String expression, String result) =>
      _dataSource.addCalculation(expression, result);
}
