
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'calculator_button.dart';

class CalculatorScreen extends StatefulWidget {
  static const String routeName = 'calculator_screen';

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String textResult = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.centerRight,
            child: Text(textResult, style: TextStyle(color: AppColors.whiteColor, fontSize: 35, fontWeight: FontWeight.w300),),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    Row(
                      children: [
                        CalculatorButton(text: 'AC', onButtonClick: onClearOperator,),
                        CalculatorButton(text: 'x', onButtonClick: onBackSpace,),
                        CalculatorButton(text: '/', onButtonClick: onDigitClick,),
                      ],
                    ),
                    Row(
                      children: [
                        CalculatorButton(text: '7', onButtonClick: onDigitClick,),
                        CalculatorButton(text: '8', onButtonClick: onDigitClick,),
                        CalculatorButton(text: '9', onButtonClick: onDigitClick,),
                      ],
                    ),
                    Row(
                      children: [
                        CalculatorButton(text: '4', onButtonClick: onDigitClick,),
                        CalculatorButton(text: '5', onButtonClick: onDigitClick,),
                        CalculatorButton(text: '6', onButtonClick: onDigitClick,),
                      ],
                    ),
                    Row(
                      children: [
                        CalculatorButton(text: '1',onButtonClick: onDigitClick,),
                        CalculatorButton(text: '2', onButtonClick: onDigitClick,),
                        CalculatorButton(text: '3', onButtonClick: onDigitClick,),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        CalculatorButton(text: '0', flex: 3, onButtonClick: onDigitClick,),
                        CalculatorButton(text: '.', flex: 2, onButtonClick: onDigitClick,),
                      ],
                    ),




                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CalculatorButton(text: '*', onButtonClick: onOperatorClick,),
                      CalculatorButton(text: '-', onButtonClick: onOperatorClick,),
                      CalculatorButton(text: '+', flex: 2, onButtonClick: onOperatorClick,),
                      CalculatorButton(text: '=', onButtonClick: onEqualClick,),
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  void onDigitClick(String text) {
    if (text == '.' && textResult.contains('.')) return;
    setState(() {
      textResult += text;
    });
  }

  void onEqualClick(String equalOperator) {
    String rhs = textResult;
    textResult = calculate(lhs, operator, rhs);
    lhs = '';
    operator = '';
    setState(() {

    });
  }

  void onClearOperator(String clearOperator) {
    textResult = '';
    lhs = '';
    operator = '';
    setState(() {

    });
  }

  void onBackSpace(String backSpaceOperator) {
    if(textResult.isEmpty) return;
    textResult = textResult.substring(0, textResult.length-1);
    setState(() {

    });
  }

    String lhs = '';
    String operator = '';
    String rhs = '';
  void onOperatorClick(String clickedOperator) {
      if (operator.isEmpty) {
        lhs = textResult;
      } else {
        rhs = textResult;
        textResult = calculate(lhs, operator, rhs);
      }
      operator = clickedOperator;
      textResult = '';
      }


  String calculate(String lhs, String operator, String rhs) {
    switch (operator) {
      case '+':
        return (double.parse(lhs) + double.parse(rhs)).toString();
      case '-':
        return (double.parse(lhs) - double.parse(rhs)).toString();
      case '*':
        return (double.parse(lhs) * double.parse(rhs)).toString();
      case '/':
        return (double.parse(lhs) / double.parse(rhs)).toString();
      default:
        return '';
    }

  }


}


