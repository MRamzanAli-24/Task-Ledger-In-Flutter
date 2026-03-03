import 'package:flutter/material.dart';

class DialogBox {
  static Widget customDialogBox({
    required BuildContext context,
    required String question,
    required String task,
    Color? color=Colors.blue
  }) {
    return AlertDialog(
      contentPadding: EdgeInsets.fromLTRB(24, 20, 24, 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.question_mark_outlined, color: color, size: 28),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  question,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.grey.shade700,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontSize: 14),
                ),
                onPressed: () async {
                  return Navigator.pop(context,true);
                },
                child: Text(task),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
