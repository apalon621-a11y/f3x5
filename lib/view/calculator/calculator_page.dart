import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/view/calculator/calculator_expression_parser.dart';
import 'package:lessons3month/viewmodel/repo/calculation_repository.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  static const _keys = [
    'AC',
    '⌫',
    '(',
    ')',
    '7',
    '8',
    '9',
    '÷',
    '4',
    '5',
    '6',
    '×',
    '1',
    '2',
    '3',
    '−',
    '.',
    '0',
    '+',
    '=',
  ];

  String _expression = '';
  String _result = '';
  bool _showingResult = false;

  void _onKeyPressed(String key) {
    if (key == '=') {
      _calculate();
      return;
    }

    setState(() {
      if (key == 'AC') {
        _expression = '';
        _result = '';
        _showingResult = false;
        return;
      }

      if (key == '⌫') {
        if (_showingResult) {
          _expression = _result;
          _result = '';
          _showingResult = false;
        }
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
        return;
      }

      if (_isOperator(key)) {
        if (_showingResult) {
          _expression = _result;
          _result = '';
          _showingResult = false;
        }
        _appendOperator(key);
        return;
      }

      if (_showingResult) {
        _expression = '';
        _result = '';
        _showingResult = false;
      }
      if (key == '.') {
        _appendDecimalPoint();
      } else {
        _expression += key;
      }
    });
  }

  void _appendOperator(String operator) {
    if (_expression.isEmpty) {
      if (operator == '−') _expression = '-';
      return;
    }

    final last = _expression[_expression.length - 1];
    if (_isOperator(last)) {
      if (operator == '−' && last != '−') {
        _expression += '-';
      } else {
        _expression =
            '${_expression.substring(0, _expression.length - 1)}'
            '${_operatorCharacter(operator)}';
      }
      return;
    }
    _expression += _operatorCharacter(operator);
  }

  void _appendDecimalPoint() {
    final lastOperand = _expression.split(RegExp(r'[+\-×÷*/()]')).last;
    if (lastOperand.contains('.')) return;
    if (_expression.isEmpty ||
        _isOperator(_expression[_expression.length - 1]) ||
        _expression.endsWith('(')) {
      _expression += '0.';
    } else {
      _expression += '.';
    }
  }

  Future<void> _calculate() async {
    if (_expression.isEmpty) return;

    final expression = _expression;
    late final String result;
    try {
      final value = CalculatorExpressionParser.evaluate(expression);
      result = _formatResult(value);
    } on FormatException catch (error) {
      setState(() {
        _result = error.message;
      });
      return;
    }

    setState(() {
      _result = result;
      _showingResult = true;
    });

    try {
      await context.read<CalculationRepository>().addCalculation(
        expression,
        result,
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Не удалось сохранить вычисление в истории: $error'),
          ),
        );
      }
    }
  }

  bool _isOperator(String value) =>
      const ['+', '-', '−', '*', '/', '×', '÷'].contains(value);

  String _operatorCharacter(String value) => value == '−' ? '-' : value;

  String _formatResult(double value) {
    final formatted = value.toStringAsPrecision(12);
    final exponentIndex = formatted.indexOf('e');
    final significand = exponentIndex < 0
        ? formatted
        : formatted.substring(0, exponentIndex);
    final exponent = exponentIndex < 0
        ? ''
        : formatted.substring(exponentIndex);
    final trimmedSignificand = significand
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
    return '$trimmedSignificand$exponent';
  }

  Color? _keyColor(String key, ColorScheme colors) {
    if (key == '=') return colors.primary;
    if (_isOperator(key) || key == '(' || key == ')') {
      return colors.secondaryContainer;
    }
    if (key == 'AC' || key == '⌫') return colors.errorContainer;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Container(
              alignment: Alignment.bottomRight,
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 140),
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _expression,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _result,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.4,
              children: [
                for (final key in _keys)
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _keyColor(key, colors),
                      foregroundColor: _keyColor(key, colors) == colors.primary
                          ? colors.onPrimary
                          : null,
                    ),
                    onPressed: () => _onKeyPressed(key),
                    child: Text(key, style: const TextStyle(fontSize: 22)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
