import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomDropDownTextfield {
  static Widget textField({
    required String label,
    required String hintText,
    String? errorText,
    required List<DropdownMenuItem<String>> itemList,
    required ValueChanged<String?> onChanged,
    dynamic? value,
    bool? toValidate=false
  }) {
    return DropdownButtonFormField<String>(
      dropdownColor: Colors.grey.shade300,menuMaxHeight: 150,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      value: value,
      items: itemList,
      isExpanded: true,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        hintStyle: MaterialStateTextStyle.resolveWith((state) {
          if (state.contains(MaterialState.error)) {
            return TextStyle(color: Colors.red.shade300);
          }
          return TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: Colors.grey.shade800,
          );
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
      validator: (value) {
        if (toValidate==true &&(value == null || value.toString().isEmpty)) {
          return errorText;
        }
        return null;
      },
    );
  }
}
