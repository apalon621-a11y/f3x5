import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/view/calculator/calculator_page.dart';
import 'package:lessons3month/viewmodel/repo/calculation_repository.dart';

void main() {
  testWidgets('calculator shows and saves a calculation', (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = _FakeCalculationRepository();
    await tester.pumpWidget(
      RepositoryProvider<CalculationRepository>.value(
        value: repository,
        child: const MaterialApp(home: Scaffold(body: CalculatorPage())),
      ),
    );

    await tester.tap(find.widgetWithText(FilledButton, '2'));
    await tester.tap(find.widgetWithText(FilledButton, '+'));
    await tester.tap(find.widgetWithText(FilledButton, '2'));
    await tester.tap(find.widgetWithText(FilledButton, '='));
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(Card).first, matching: find.text('4')),
      findsOneWidget,
    );
    expect(repository.calculations, [('2+2', '4')]);
  });
}

class _FakeCalculationRepository implements CalculationRepository {
  final List<(String, String)> calculations = [];

  @override
  Future<void> addCalculation(String expression, String result) async {
    calculations.add((expression, result));
  }

  @override
  Stream<List<CalculationHistoryData>> watchHistory() => Stream.value([]);
}
