import 'package:expense_tracker/provider/category_provider.dart';
import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/provider/task_provider.dart';
import 'package:expense_tracker/ui/screens/add_expense.dart';
import 'package:expense_tracker/ui/screens/single_expense.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../widgets/dialog_box.dart';
import '../widgets/expense_card.dart';

class ExpenseScreen extends StatefulWidget {
  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  TextEditingController searchController = TextEditingController();
  String searchby = "All";

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Expense",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const Spacer(),
                  FloatingActionButton.small(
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

              const SizedBox(height: 12),
              Consumer<ExpenseProvider>(
                builder: (context, provider, child) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Search"),
                            const SizedBox(height: 6),
                            TextField(
                              onChanged: (value) {
                                provider.updateSearch(
                                  query: value,
                                  filterType: searchby,
                                  filterCategory: provider.filterCategory
                                );
                              },
                              controller: searchController,
                              cursorColor: Colors.blue.shade500,
                              decoration: InputDecoration(
                                suffixIcon: const Icon(
                                  Icons.search,
                                  color: Colors.blue,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    color: Colors.blue.shade500,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    color: Colors.blue.shade500,
                                  ),
                                ),
                                isDense: true,
                              ),
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Search By"),
                            const SizedBox(height: 6),
                            DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    color: Colors.blue.shade500,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    color: Colors.blue.shade500,
                                  ),
                                ),
                              ),
                              dropdownColor: Colors.grey.shade300,
                              value: searchby,
                              items: const [
                                DropdownMenuItem(
                                  value: "All",
                                  child: Text("All"),
                                ),
                                DropdownMenuItem(
                                  value: "Title",
                                  child: Text("Title"),
                                ),
                                DropdownMenuItem(
                                  value: "Amount",
                                  child: Text("Amount"),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  searchby = value!;
                                });
                                provider.updateSearch(
                                  query: searchController.text,
                                  filterType: searchby,
                                  filterCategory: provider.filterCategory
                                );
                              },
                              isDense: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Filter",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 3),
                        Icon(Icons.filter_list, color: Colors.white),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Consumer<CategoryProvider>(
                      builder: (ctx, provider, child) {
                        return Consumer<ExpenseProvider>(
                          builder: (ctxEP, providerEP, child) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  ChoiceChip(
                                    label: Text(
                                      "All",
                                      style: TextStyle(
                                        color: providerEP.filterCategory == null
                                            ? Colors
                                                  .white
                                            : Colors
                                                  .black,
                                      ),
                                    ),
                                    selected: providerEP.filterCategory == null,
                                    selectedColor: Colors.blue,
                                    backgroundColor: Colors.white,
                                    checkmarkColor: Colors.white,
                                    onSelected: (selected) {
                                      providerEP.updateSearch(
                                        query: searchController.text,
                                        filterType: searchby,
                                        filterCategory: null
                                      );
                                    },
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(15),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  ...provider.list.map((category) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        right: 8.0,
                                      ),
                                      child: ChoiceChip(
                                        selectedColor: Colors.blue,
                                        checkmarkColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(15),
                                        ),
                                        label: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxWidth: 120,
                                          ),
                                          child: Text(
                                            category,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                              providerEP.filterCategory == category
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ),
                                        selected: providerEP.filterCategory == category,
                                        onSelected: (selected) {
                                          providerEP.updateSearch(
                                            query: searchController.text,
                                            filterType: searchby,
                                            filterCategory: category,
                                          );
                                        },
                                      ),
                                    );
                                  }).toList(),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Consumer<ExpenseProvider>(
                  builder: (ctx, provider, child) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (provider.expenseList.isEmpty) {
                      return Center(
                        child: Text(
                          "No data found",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: provider.expenseList.length,
                      itemBuilder: (ctx, index) {
                        final expense = provider.expenseList[index];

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
                            context: ctx,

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
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
