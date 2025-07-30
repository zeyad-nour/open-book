// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

class FormStayle extends StatelessWidget {
  final double Paddingvalue;
  final Color backgroundForm;
  final bool Fill;
  final double widthBorder;
  final Text Hint;
  final Icon PreFixicon;
  final int MaxLength;
  final Color ColorBorder;
  final double FontSize;
  final Color colorhint;
  final TextEditingController controller;
  final Function Valid;

  const FormStayle({
    super.key,
    required this.Paddingvalue,
    required this.backgroundForm,
    required this.Fill,
    required this.widthBorder,
    required this.Hint,
    required this.MaxLength,
    required this.ColorBorder,
    required this.PreFixicon,
    required this.FontSize,
    required this.colorhint,
    required this.controller,
    required this.Valid,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(Paddingvalue),
      child: TextFormField(
        validator: Valid(),
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(width: widthBorder, color: ColorBorder),
          ),
          prefixIcon: PreFixicon,
          hint: Hint,
          hintStyle: TextStyle(
            fontSize: FontSize,
            fontWeight: FontWeight.w900,
            color: colorhint,
          ),
          fillColor: backgroundForm,
          filled: Fill,
          hintMaxLines: MaxLength,
        ),
      ),
    );
  }
}
