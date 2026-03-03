import 'package:collection/collection.dart';
import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:expense_tracker/data/models/task_model.dart';
import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/ui/screens/single_expense.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SingleTask extends StatefulWidget {
  TaskModel task;

  SingleTask({super.key, required this.task});

  @override
  State<SingleTask> createState() => _SingleTaskState();
}

class _SingleTaskState extends State<SingleTask> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 24,
              right: 24,
              top: 70,
              bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Task Details",
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: widget.task.status
                        ? Colors.green.shade600
                        : Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      widget.task.status ? "Complete" : "Incomplete",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListView(
                      children: [
                        buildDetail("Title", widget.task.title),

                        buildDetail("Due Date", widget.task.dueDate.toString()),

                        widget.task.expenseId != null
                            ? Consumer<ExpenseProvider>(
                          builder: (context, provider, child) {
                            final expense = provider.expenseList.firstWhereOrNull(
                                  (expense) => expense.id == widget.task.expenseId,
                            );
                            return InkWell(
                              onTap: expense != null
                                  ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SingleExpense(expense: expense!),
                                  ),
                                );
                              }
                                  : null,
                              child: buildDetail(
                                "Related Expense",
                                expense?.title ?? "Expense deleted",
                              ),
                            );
                          },
                        )
                            : buildDetail("Related Expense", "No Related Expense Found"),
                        buildDetail("Description", widget.task.desc),


                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 36,
            left: 8,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.transparent,
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
