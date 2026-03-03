import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/provider/income_provider.dart';
import 'package:expense_tracker/provider/task_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreenWidgets {
  static Widget homeCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("This month", style: Theme.of(context).textTheme.bodyMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Consumer<ExpenseProvider>(
                builder: (context, provider, child) {
                  return Text(
                    "Rs. ${provider.spent} spent",
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineMedium,
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 2)],
                ),
                padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    Text(
                      "Budget",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Consumer<IncomeProvider>(
                      builder: (context, provider, child) {
                        return Container(
                          constraints: BoxConstraints(maxWidth: 200),
                          child: Text(
                            "Rs. ${provider.budget}",
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Consumer<IncomeProvider>(
            builder: (context, providerIP, child) {
              return SizedBox(
                child: Consumer<ExpenseProvider>(
                  builder: (context, providerEP, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 400),
                          child: Text(
                            "${((providerEP.totalExpense / providerIP.totalIncome) * 100).toStringAsFixed(2)} % used",
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 400),
                          child: Text(
                            "Rs. ${providerIP.totalIncome - providerEP.totalExpense} left",
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
          SizedBox(height: 5),
          Consumer<IncomeProvider>(
            builder: (context, providerIP, child) {
              return SizedBox(
                child: Consumer<ExpenseProvider>(
                  builder: (context, providerEP, child) {
                    return LinearProgressIndicator(
                      borderRadius: BorderRadius.circular(8),
                      minHeight: 9,
                      value:
                          (((providerEP.totalExpense / providerIP.totalIncome) *
                                      100) *
                                  0.01)
                              .clamp(0.0, 1.0),
                      color: Colors.blue,
                      backgroundColor: Colors.blue.shade100,
                    );
                  },
                ),
              );
            },
          ),
          SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(
                  constraints: BoxConstraints(minWidth: 105),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.shade100,
                    borderRadius: BorderRadius.circular(22),
                    border: BoxBorder.all(color: Colors.greenAccent.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.white60,
                        child: Icon(
                          Icons.arrow_downward_outlined,
                          color: Colors.greenAccent.shade700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Consumer<IncomeProvider>(
                        builder: (context, provider, child) {
                          return RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: "In\n",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                TextSpan(
                                  text: "Rs. ${provider.totalIncome}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.greenAccent.shade700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 5),
                //overview of spent money
                Container(
                  constraints: BoxConstraints(minWidth: 105),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(22),
                    border: BoxBorder.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.white60,
                        child: Icon(
                          Icons.arrow_upward_rounded,
                          color: Colors.orange.shade700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Consumer<ExpenseProvider>(
                        builder: (context, provider, child) {
                          return RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: "Out\n",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                TextSpan(
                                  text: "Rs. ${provider.totalExpense}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.orange.shade700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 5),
                Container(
                  constraints: BoxConstraints(minWidth: 105),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(22),
                    border: BoxBorder.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.white60,
                        child: Icon(
                          Icons.check_circle_outline_outlined,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Consumer<TaskProvider>(
                        builder: (BuildContext context, TaskProvider provider, Widget? child) {
                          return RichText(
                            text: TextSpan(
                              children: <TextSpan>[
                                TextSpan(
                                  text: "Task\n",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                TextSpan(
                                  text: "${provider.openTask} open",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },

                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget addButtonWidget({
    required Icon cardIcon,
    required BuildContext context,
    required Widget page,
    required String task,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        padding: EdgeInsets.all(8),
        height: 80,
        width: 180,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 2,
              blurRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: 60,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.blue,
              ),
              child: Icon(cardIcon.icon, color: Colors.white, size: 30),
            ),
            SizedBox(width: 5),
            Flexible(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Quick Add\n",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextSpan(
                      text: task,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
