class CalculatorExpressionParser {
  final String _expression;
  int _position = 0;

  CalculatorExpressionParser(String expression)
    : _expression = expression.replaceAll(RegExp(r'\s+'), '');

  static double evaluate(String expression) {
    final parser = CalculatorExpressionParser(expression);
    final value = parser._parseExpression();
    if (parser._position != parser._expression.length) {
      throw const FormatException('Некорректное выражение');
    }
    if (!value.isFinite) {
      throw const FormatException('Результат не является числом');
    }
    return value;
  }

  double _parseExpression() {
    var value = _parseTerm();
    while (_match('+') || _match('-')) {
      final operator = _expression[_position - 1];
      final right = _parseTerm();
      value = operator == '+' ? value + right : value - right;
    }
    return value;
  }

  double _parseTerm() {
    var value = _parseUnary();
    while (_match('*') || _match('×') || _match('/') || _match('÷')) {
      final operator = _expression[_position - 1];
      final right = _parseUnary();
      if ((operator == '/' || operator == '÷') && right == 0) {
        throw const FormatException('На ноль делить нельзя');
      }
      value = switch (operator) {
        '*' || '×' => value * right,
        _ => value / right,
      };
    }
    return value;
  }

  double _parseUnary() {
    if (_match('+')) return _parseUnary();
    if (_match('-')) return -_parseUnary();
    return _parsePrimary();
  }

  double _parsePrimary() {
    if (_match('(')) {
      final value = _parseExpression();
      if (!_match(')')) {
        throw const FormatException('Не закрыта скобка');
      }
      return value;
    }

    return _parseNumber();
  }

  double _parseNumber() {
    final start = _position;
    var hasDigit = false;
    var hasDecimalPoint = false;

    while (_position < _expression.length) {
      final character = _expression[_position];
      if (_isDigit(character)) {
        hasDigit = true;
        _position++;
      } else if (character == '.' && !hasDecimalPoint) {
        hasDecimalPoint = true;
        _position++;
      } else {
        break;
      }
    }

    if (!hasDigit) {
      throw const FormatException('Ожидалось число');
    }
    return double.parse(_expression.substring(start, _position));
  }

  bool _match(String character) {
    if (_position >= _expression.length ||
        _expression[_position] != character) {
      return false;
    }
    _position++;
    return true;
  }

  bool _isDigit(String character) =>
      character.codeUnitAt(0) >= 48 && character.codeUnitAt(0) <= 57;
}
