import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfield {
  static Widget textField({
    TextEditingController? controller,
    required String label,
    required String hintText,
    String ?errorText,
    required bool isNumber,
    required bool toValidate
  }) {
    return TextFormField(
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      keyboardType: isNumber
          ? TextInputType.numberWithOptions(signed: false, decimal: true)
          : TextInputType.text,
      maxLines: toValidate?1:4,
      cursorColor: Colors.blue.shade500,
      cursorErrorColor: Colors.red.shade300,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        hintStyle: MaterialStateTextStyle.resolveWith((state) {
          if (state.contains(MaterialState.error)) {
            return TextStyle(color: Colors.red.shade300);
          }
          return TextStyle(color: Colors.blue.shade500);
        }),
        floatingLabelStyle: MaterialStateTextStyle.resolveWith((state) {
          if (state.contains(MaterialState.error)) {
            return TextStyle(color: Colors.red.shade300);
          }
          if (state.contains(MaterialState.focused)) {
            return TextStyle(color: Colors.blue.shade500);
          }
          return TextStyle(color: Colors.grey.shade500);
        }),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey.shade500, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blue.shade500, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red.shade300, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red.shade300, width: 2),
        ),
      ),
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      validator: (value) {
        if(!toValidate){
          return null;
        }
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }
        if (isNumber) {
          final numValue = double.tryParse(value!);
          if (numValue == null || numValue <= 0) {
            return "Enter correct numbers";
          }
        }
        return null;
      },
    );
  }
}
