import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ExpenseCard {
  static Widget card({
    required ExpenseModel expense,
    required BuildContext context,
    required VoidCallback editCallback,
    required VoidCallback deleteCallback,
  }) {
    return Container(
      margin: EdgeInsets.all(3),
      padding: EdgeInsets.all(8),
      height: 70,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade500,
            spreadRadius: 0.5,
            blurRadius: 0.5,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(FontAwesomeIcons.receipt, color: Colors.blue.shade500),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Text(
                      "\$${expense.amount}",
                      style: Theme.of(context).textTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(width: 5),
                    Container(
                      padding: EdgeInsets.only(top: 2,bottom: 2,left: 5,right: 5),
                      constraints: BoxConstraints(maxWidth: 80),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),border: Border.all(color: Colors.blue.shade500),
                        color: Colors.blue.shade50
                      ),
                      child: Text(
                        expense.category,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.grey.shade700),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton(
            color: Colors.grey.shade300,
            onSelected: (value) {
              if (value == "update") {
                editCallback();
              } else if (value == "delete") {
                deleteCallback();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: "update", child: Text("Update")),
              PopupMenuItem(value: "delete", child: Text("Delete")),
            ],
          ),
        ],
      ),
    );
  }
}
