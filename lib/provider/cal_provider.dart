import 'package:flutter/widgets.dart';
import 'package:math_expressions/math_expressions.dart';

class CalProvider extends ChangeNotifier {
  String _userinput = '';
  String get userinput => _userinput;

  String _answer = '';
  String get answer => _answer;

  /// Add number or operator
  void addInput(String value) {
    _userinput += value;
    notifyListeners();
  }

  /// Clear everything
  void clear() {
    _userinput = '';
    _answer = '';
    notifyListeners();
  }

  /// Toggle sign of the last number only
  void toggleSign() {
    if (_userinput.isEmpty) return;

    // Find the index of last operator (+ - x /)
    int lastOpIndex = _userinput.lastIndexOf(RegExp(r'[+\-x/]'));

    // Extract last number
    String lastNum = _userinput.substring(lastOpIndex + 1);

    if (lastNum.isEmpty) return;

    // Flip sign
    if (lastNum.startsWith('-')) {
      lastNum = lastNum.substring(1);
    } else {
      lastNum = '-$lastNum';
    }

    // Replace last number in the input
    _userinput = _userinput.substring(0, lastOpIndex + 1) + lastNum;

    notifyListeners();
  }

  /// Delete last character
  void delete() {
    if (_userinput.isNotEmpty) {
      _userinput = _userinput.substring(0, _userinput.length - 1);
      notifyListeners();
    }
  }

  //Calculate percentage
  void percentage() {
    if (_userinput.isNotEmpty) {
      try {
        double value = double.parse(_userinput);
        value = value / 100; // simple percentage
        _userinput = value.toString();
        _answer = _userinput;
      } catch (e) {
        _answer = "Error";
      }
      notifyListeners();
    }
  }

  /// Evaluate the expression
  void calculate() {
    if (_userinput.isEmpty) return;

    String finalInput = _userinput.replaceAll('x', '*');
    finalInput = finalInput.replaceAll('%', '/100');

    try {
      Parser parser = Parser();
      Expression expression = parser.parse(finalInput);
      ContextModel contextModel = ContextModel();
      double eval = expression.evaluate(EvaluationType.REAL, contextModel);

      if (eval == eval.toInt()) {
        _answer = eval.toInt().toString();
      } else {
        _answer = eval.toStringAsFixed(6);
        _answer = _answer.replaceFirst(RegExp(r'0+$'), '');
        _answer = _answer.replaceFirst(RegExp(r'\.$'), '');
      }

      // ✅ Answer ko upar bhej do aur next calculation answer se continue ho
      _userinput = _answer;
    } catch (e) {
      _answer = "Error";
    }

    notifyListeners();
  }
}
