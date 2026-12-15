import 'package:lessons3month/model/note_model.dart';

abstract class CalculationRepository {
  Stream<List<CalculationHistoryData>> watchHistory();
  Future<void> addCalculation(String expression, String result);
}
