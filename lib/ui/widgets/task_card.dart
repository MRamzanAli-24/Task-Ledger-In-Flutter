import 'package:expense_tracker/data/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

class TaskCard {
  static DateTime getDate(String date) {
    DateFormat format = DateFormat("dd/MM/yyyy");
    return format.parse(date);
  }

  static bool isOverdue(TaskModel task) {
    DateTime today = DateTime.now();
    today = DateTime(today.year, today.month, today.day);
    DateTime dueDate = getDate(task.dueDate);
    return !task.status && today.isAfter(dueDate);
  }

  static bool isUpcoming(TaskModel task) {
    DateTime today = DateTime.now();
    today = DateTime(today.year, today.month, today.day);
    DateTime dueDate = getDate(task.dueDate);
    return !task.status && today.isBefore(dueDate);
  }

  static Widget card({
    required TaskModel task,
    required BuildContext context,
    required VoidCallback editCallback,
    required VoidCallback deleteCallback,
  }) {
    Color bgColor;
    if (task.status == true) {
      bgColor = Colors.white;
    } else if (isOverdue(task)) {
      bgColor = Colors.red.shade100;
    } else if (isUpcoming(task)) {
      bgColor = Colors.white;
    } else {
      bgColor = Colors.white;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.only(bottom: 5, left: 8),
      height: 70,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            spreadRadius: 1,
            blurRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(FontAwesomeIcons.tasks, color: Colors.blue.shade500),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      task.dueDate,
                      style: TextStyle(
                        fontSize: 12,
                        color: isOverdue(task)
                            ? Colors.red.shade800
                            : Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 5),
                      constraints: const BoxConstraints(maxWidth: 110),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: task.status == true
                            ? Colors.blue
                            : Colors.red.shade500,
                      ),
                      child: Text(
                        task.status == true ? "Completed" : "Incomplete",
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          fontSize: 9,
                        ),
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
            itemBuilder: (context) => const [
              PopupMenuItem(value: "update", child: Text("Update")),
              PopupMenuItem(value: "delete", child: Text("Delete")),
            ],
          ),
        ],
      ),
    );
  }
}