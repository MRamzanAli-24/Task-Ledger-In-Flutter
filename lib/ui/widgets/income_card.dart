import 'package:expense_tracker/data/models/income_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IncomeCard {
  static Widget card({
    required IncomeModel income,
    required BuildContext context,
    required VoidCallback editCallback,
    required VoidCallback deleteCallback,
  }) {
    return Container(
      margin: EdgeInsets.all(3),
      padding: EdgeInsets.all(8),
      height: 60,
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
          Icon(FontAwesomeIcons.sackDollar, color: Colors.blue.shade500),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  income.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "\$${income.amount}",
                  style: Theme.of(context).textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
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
