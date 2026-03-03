import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/provider/income_provider.dart';
import 'package:expense_tracker/provider/task_provider.dart';
import 'package:expense_tracker/ui/screens/add_expense.dart';
import 'package:expense_tracker/ui/screens/add_income.dart';
import 'package:expense_tracker/ui/screens/single_expense.dart';
import 'package:expense_tracker/ui/screens/single_income.dart';
import 'package:expense_tracker/ui/screens/single_task.dart';
import 'package:expense_tracker/ui/widgets/expense_card.dart';
import 'package:expense_tracker/ui/widgets/home_screen_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../provider/bottom_navigator_provider.dart';
import '../widgets/dialog_box.dart';
import '../widgets/income_card.dart';
import '../widgets/task_card.dart';
import 'add_task.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        body: SingleChildScrollView(
          padding: EdgeInsets.only(right: 8, left: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              Text(
                "Expense Tracking App",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 8),
              HomeScreenWidgets.homeCard(context),
              SizedBox(height: 8),
              SizedBox(
                height: 70,
                child: ListView(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  children: [
                    HomeScreenWidgets.addButtonWidget(
                      cardIcon: FaIcon(FontAwesomeIcons.sackDollar),
                      context: context,
                      page: AddIncome(toAdd: true),
                      task: "Add Income",
                    ),
                    SizedBox(width: 8),
                    HomeScreenWidgets.addButtonWidget(
                      cardIcon: FaIcon(FontAwesomeIcons.receipt),
                      context: context,
                      page: AddExpense(toAdd: true),
                      task: "Add Expense",
                    ),
                    SizedBox(width: 8),
                    HomeScreenWidgets.addButtonWidget(
                      cardIcon: FaIcon(FontAwesomeIcons.tasks),
                      context: context,
                      page: AddTask(toAdd: true),
                      task: "Add Task",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Text(
                    "Income",
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge!.copyWith(fontSize: 20),
                  ),
                  Spacer(),
                  FloatingActionButton.small(
                    heroTag: "fab_add_income",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddIncome(toAdd: true),
                        ),
                      );
                    },
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              Consumer<IncomeProvider>(
                builder: (context, provider, child) {
                  if (provider.fullList.isEmpty == true) {
                    return Text(
                      "No income of this month is available",
                      style: Theme.of(context).textTheme.bodyMedium,
                    );
                  }
                  if (provider.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    );
                  }
                  final limitedList = provider.fullList
                      .where((task) {
                        List<String> split = task.date.split("/");
                        return int.parse(split[1]) == DateTime.now().month;
                      })
                      .take(3)
                      .toList();
                  return Column(
                    children: limitedList.map((income) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SingleIncome(income: income),
                            ),
                          );
                        },
                        child: IncomeCard.card(
                          income: income,
                          context: context,
                          editCallback: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return DialogBox.customDialogBox(
                                  context: dialogContext,
                                  question:
                                      "Do you want to Update this income?",
                                  task: 'Update',
                                );
                              },
                            );

                            if (result == true) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      AddIncome(toAdd: false, income: income),
                                ),
                              );
                            }
                          },

                          deleteCallback: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return DialogBox.customDialogBox(
                                  context: dialogContext,
                                  question:
                                      "Do you want to delete this income?",
                                  task: 'Delete',
                                  color: Colors.red,
                                );
                              },
                            );

                            if (result == true) {
                              await provider.deleteIncome(income);
                            }
                          },
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              Consumer<BottomNavProvider>(
                builder: (context, provider, child) {
                  return Row(
                    children: [
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            provider.goToPage(1);
                          });
                        },
                        child: Text(
                          "View All",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  );
                },
              ),
              Row(
                children: [
                  Text(
                    "Expense",
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge!.copyWith(fontSize: 20),
                  ),
                  Spacer(),
                  FloatingActionButton.small(
                    heroTag: "fab_add_expense",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddExpense(toAdd: true),
                        ),
                      );
                    },
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              Consumer<ExpenseProvider>(
                builder: (context, provider, child) {
                  if (provider.fullList.isEmpty == true) {
                    return Text(
                      "No task for this month is available",
                      style: Theme.of(context).textTheme.bodyMedium,
                    );
                  }
                  if (provider.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    );
                  }
                  final limitedList = provider.fullList
                      .where((task) {
                        List<String> split = task.date.split("/");
                        return int.parse(split[1]) == DateTime.now().month;
                      })
                      .take(3)
                      .toList();
                  return Column(
                    children: limitedList.map((expense) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SingleExpense(expense: expense),
                            ),
                          );
                        },
                        child: ExpenseCard.card(
                          expense: expense,
                          context: context,
                          editCallback: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return DialogBox.customDialogBox(
                                  context: dialogContext,
                                  question:
                                      "Do you want to Update this expense?",
                                  task: 'Update',
                                );
                              },
                            );

                            if (result == true) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AddExpense(
                                    toAdd: false,
                                    expense: expense,
                                  ),
                                ),
                              );
                            }
                          },

                          deleteCallback: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return DialogBox.customDialogBox(
                                  context: dialogContext,
                                  question:
                                      "Do you want to delete this expense?",
                                  task: 'Delete',
                                  color: Colors.red,
                                );
                              },
                            );

                            if (result == true) {
                              await provider.deleteExpense(expense);
                            }
                          },
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              Consumer<BottomNavProvider>(
                builder: (context, provider, child) {
                  return Row(
                    children: [
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            provider.goToPage(2);
                          });
                        },
                        child: Text(
                          "View All",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  );
                },
              ),
              Row(
                children: [
                  Text(
                    "Task",
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge!.copyWith(fontSize: 20),
                  ),
                  Spacer(),
                  FloatingActionButton.small(
                    heroTag: "fab_add_task",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AddTask(toAdd: true)),
                      );
                    },
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              Consumer<TaskProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    );
                  }
                  final limitedList = provider.fullList
                      .where((task) {
                        List<String> split = task.dueDate.split("/");
                        return int.parse(split[1]) == DateTime.now().month;
                      })
                      .take(3)
                      .toList();
                  if (limitedList.isEmpty) {
                    return Text(
                      "No task of this month is available",
                      style: Theme.of(context).textTheme.bodyMedium,
                    );
                  }
                  return Column(
                    children: List.generate(limitedList.length, (index) {
                      return Row(
                        children: [
                          Checkbox(
                            value: limitedList[index].status,
                            onChanged: (value) {
                              provider.updateTaskStatus(limitedList[index].id!, value!);
                            },
                            activeColor: Colors.blue,
                            checkColor: Colors.white,
                            side: BorderSide(
                              color: Colors.grey.shade400,
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SingleTask(task: limitedList[index]),
                                  ),
                                );
                              },
                              child: TaskCard.card(
                                task: limitedList[index],
                                context: context,
                                editCallback: () async {
                                  final result = await showDialog<bool>(
                                    context: context,
                                    builder: (dialogContext) {
                                      return DialogBox.customDialogBox(
                                        context: dialogContext,
                                        question:
                                        "Do you want to Update this task?",
                                        task: 'Update',
                                      );
                                    },
                                  );

                                  if (result == true) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => AddTask(
                                          toAdd: false,
                                          task: limitedList[index],
                                        ),
                                      ),
                                    );
                                  }
                                },

                                deleteCallback: () async {
                                  final result = await showDialog<bool>(
                                    context: context,
                                    builder: (dialogContext) {
                                      return DialogBox.customDialogBox(
                                        context: dialogContext,
                                        question:
                                        "Do you want to delete this task?",
                                        task: 'Delete',
                                        color: Colors.red,
                                      );
                                    },
                                  );

                                  if (result == true) {
                                    await provider.deleteTask(
                                      limitedList[index],
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  );                },
              ),
              Consumer<BottomNavProvider>(
                builder: (context, provider, child) {
                  return Row(
                    children: [
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            provider.goToPage(3);
                          });
                        },
                        child: Text(
                          "View All",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
