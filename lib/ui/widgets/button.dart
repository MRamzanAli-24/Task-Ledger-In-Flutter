import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Button {
  static Widget customButton({
    required VoidCallback callback,
    required String task,
    required Color backColor,
    required Color foreColor
  }) {
    return ElevatedButton(
      onPressed: callback,

      style: ElevatedButton.styleFrom(
        textStyle: TextStyle(fontSize: 15),
        backgroundColor: backColor,
        foregroundColor: foreColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(18))
      ),
      child: Text(task),
    );
  }
}
