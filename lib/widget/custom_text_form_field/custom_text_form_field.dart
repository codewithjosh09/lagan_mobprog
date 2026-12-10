import 'package:flutter/services.dart';
import 'package:lagan_mobprog/constant.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.validator,
    required this.onSaved,
    required this.controller,
    this.isObscure = false,
    required this.fontSize,
    required this.fontColor,
    required this.height,
    required this.width,
    this.hintTextSize = 12,
    this.hintText = '',
    this.fillColor = Colors.black12,
    this.keyboardType = TextInputType.text,
    this.maxLength = 200,
  });

  final Function(dynamic) validator;
  final Function(dynamic) onSaved;
  final TextEditingController controller;
  final bool isObscure;
  final double fontSize;
  final Color fontColor;
  final double height;
  final double width;
  final double hintTextSize;
  final String hintText;
  final Color fillColor;
  final TextInputType keyboardType;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) => validator(value),
      onSaved: (value) => onSaved(value),
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,
      inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
      style: TextStyle(fontSize: fontSize.toDouble(), color: fontColor),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.fromLTRB(width, height, width, height),
        focusColor: Colors.black12,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: fbDarkPrimary, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        errorStyle: TextStyle(fontFamily: 'Frutiger'),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: fbLightPrimary, width: 2.0),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        filled: true,
        hintStyle: TextStyle(
          fontSize: hintTextSize.toDouble(),
          color: Colors.black12,
          fontFamily: 'Frutiger',
        ),
        hintText: hintText,
        fillColor: fillColor,
      ),
    );
  }
}
