

import 'package:flutter/material.dart';
import 'app_colors.dart';
typedef  OnButtonClick = void Function(String);

class CalculatorButton extends StatelessWidget {
  final String text;
  final int flex ;
  final Color backgroundColor;
  final OnButtonClick onButtonClick;

  CalculatorButton({required this.text, this.flex = 1, this.backgroundColor = AppColors.darkGreyColor, required this.onButtonClick});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FloatingActionButton(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(text, style: TextStyle(color: AppColors.darkBlueColor, fontSize: 30),),
          onPressed: (){
            onButtonClick(text);
          },
        ),
      ),
    );
  }

}