import 'dart:math';

import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:expense_tracker/provider/category_provider.dart';
import 'package:expense_tracker/provider/expense_provider.dart';
import 'package:expense_tracker/ui/widgets/custom_drop_down_textfield.dart';
import 'package:expense_tracker/ui/widgets/custom_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_calendar_picker/cupertino_calendar_picker.dart';
import 'package:provider/provider.dart';

import '../widgets/button.dart';
import '../widgets/dialog_box.dart';

class AddExpense extends StatefulWidget {
  final toAdd;
  final expense;

  AddExpense({required bool this.toAdd, ExpenseModel? this.expense});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  final formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();

  TextEditingController amountController = TextEditingController();

  TextEditingController expenseCategoryController = TextEditingController();

  TextEditingController noteController = TextEditingController();

  TextEditingController dateTimeController = TextEditingController();

  String? category;
  int month = DateTime.now().month;
  int day = DateTime.now().day;
  int year = DateTime.now().year;

  void setData() {
    titleController.text = widget.expense.title;
    amountController.text = widget.expense.amount.toString();
    category = widget.expense.category;
    noteController.text = widget.expense.note ?? "";
    dateTimeController.text = widget.expense.date;
    List<String> parts = widget.expense.date.split("/");
    day = int.parse(parts[0]);
    month = int.parse(parts[1]);
    year = int.parse(parts[2]);
  }

  @override
  void initState() {
    super.initState();
    widget.toAdd
        ? dateTimeController.text =
              "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}"
        : setData();
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    noteController.dispose();
    dateTimeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            child: ListView(
              children: [
                SizedBox(height: 15),
                Row(
                  children: [
                    SizedBox(width: 35),
                    Text(
                      widget.toAdd ? "Add Expense" : "Update Expense",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Form(
                  key: formKey,
                  child: Column(
                    children: <Widget>[
                      CustomTextfield.textField(
                        controller: titleController,
                        label: "Enter Expense Title",
                        hintText: "Title",
                        errorText: '* Please enter Expense Title',
                        isNumber: false,
                        toValidate: true,
                      ),
                      SizedBox(height: 10),
                      CustomTextfield.textField(
                        controller: amountController,
                        label: "Enter Expense Amount",
                        hintText: "Amount",
                        errorText: '* Please enter Expense Amount',
                        isNumber: true,
                        toValidate: true,
                      ),
                      SizedBox(height: 10),
                      Consumer<CategoryProvider>(
                        builder: (ctxProvider, provider, child) {
                          return Row(
                            children: [
                              Expanded(
                                child: CustomDropDownTextfield.textField(
                                  label: "Category",
                                  hintText: "Select Category",
                                  toValidate: true,
                                  itemList: provider.list
                                      .map(
                                        (item) => DropdownMenuItem(
                                          value: item,
                                          child: Text(item),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      category = value;
                                    });
                                  },
                                  value: category,
                                  errorText: "Please select a category"
                                ),
                              ),
                              SizedBox(width: 10),
                              InkWell(
                                child: CircleAvatar(
                                  backgroundColor: Colors.blue.shade400,
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                                onTap: () async {
                                  showModalBottomSheet(
                                    context: ctxProvider,
                                    backgroundColor: Colors.white,
                                    isScrollControlled: true,
                                    builder: (ctx) {
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          bottom: MediaQuery.of(
                                            context,
                                          ).viewInsets.bottom,
                                        ),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Add Category",
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.headlineMedium,
                                              ),
                                              SizedBox(height: 5),
                                              CustomTextfield.textField(
                                                controller:
                                                    expenseCategoryController,
                                                label:
                                                    "Enter New Expense Category",
                                                hintText: "Category",
                                                errorText:
                                                    "* Please enter Expense Category",
                                                isNumber: false,
                                                toValidate: true,
                                              ),
                                              SizedBox(height: 5),
                                              SizedBox(
                                                width: double.infinity,
                                                height: 50,
                                                child: Button.customButton(
                                                  callback: () async {
                                                    final bool?
                                                    confirm = await showDialog<bool>(
                                                      context: context,
                                                      builder: (context) {
                                                        return DialogBox.customDialogBox(
                                                          context: context,
                                                          question:
                                                              "Do you want to add this Category?",
                                                          task: "Add",
                                                        );
                                                      },
                                                    );

                                                    if (confirm == true) {
                                                      await provider.addToList(
                                                        expenseCategoryController
                                                            .text,
                                                      );

                                                      expenseCategoryController
                                                          .clear();

                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Row(
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .check_circle,
                                                                color: Colors
                                                                    .green,
                                                              ),
                                                              SizedBox(
                                                                width: 5,
                                                              ),
                                                              Text(
                                                                "Category Added Successfully",
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      );

                                                      Navigator.pop(
                                                        context,
                                                      ); // Close BottomSheet
                                                    }
                                                  },
                                                  task: 'Add',
                                                  backColor:
                                                      Colors.blue.shade400,
                                                  foreColor: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                              SizedBox(width: 3),
                              InkWell(
                                onTap: () async {
                                  showModalBottomSheet(
                                    context: ctxProvider,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (ctx) {
                                      return DraggableScrollableSheet(
                                        maxChildSize: 0.9,
                                        expand: false,
                                        builder: (ctx, scrollController) {
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                    top: Radius.circular(25),
                                                  ),
                                            ),
                                            padding: EdgeInsets.all(8),
                                            child: Column(
                                              children: [
                                                SizedBox(height: 8),
                                                Center(
                                                  child: Container(
                                                    width: 50,
                                                    height: 5,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade400,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 10),
                                                Text(
                                                  textAlign: TextAlign.start,
                                                  "Delete Category",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                SizedBox(height: 10),
                                                Expanded(
                                                  child: Consumer<CategoryProvider>(
                                                    builder: (ctx, provider, child) {
                                                      return ListView.builder(
                                                        controller:
                                                            scrollController,
                                                        itemCount: provider
                                                            .list
                                                            .length,
                                                        itemBuilder: (ctx, index) {
                                                          return Container(
                                                            height: 50,
                                                            margin:
                                                                EdgeInsets.all(
                                                                  5,
                                                                ),
                                                            padding:
                                                                EdgeInsets.all(
                                                                  5,
                                                                ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        18,
                                                                      ),
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    provider
                                                                        .list[index],
                                                                    style: Theme.of(ctx)
                                                                        .textTheme
                                                                        .bodyLarge,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ),
                                                                IconButton(
                                                                  icon: Icon(
                                                                    CupertinoIcons
                                                                        .delete_simple,
                                                                    color: Colors
                                                                        .red,
                                                                  ),
                                                                  onPressed: () async {
                                                                    final bool?
                                                                    confirm = await showDialog<bool>(
                                                                      context:
                                                                          ctx,
                                                                      builder: (context) {
                                                                        return DialogBox.customDialogBox(
                                                                          context:
                                                                              context,
                                                                          question:
                                                                              "Do you want to delete this Category?",
                                                                          task:
                                                                              "Delete",
                                                                          color:
                                                                              Colors.red,
                                                                        );
                                                                      },
                                                                    );

                                                                    if (confirm ==
                                                                        true) {
                                                                      await provider.removeFromList(
                                                                        provider
                                                                            .list[index],
                                                                      );
                                                                    }
                                                                  },
                                                                ),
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
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                                child: CircleAvatar(
                                  backgroundColor: Colors.blue.shade400,
                                  child: Icon(
                                    Icons.remove,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      TextField(
                        enableInteractiveSelection: false,
                        showCursor: false,
                        maxLines: 1,
                        readOnly: true,
                        controller: dateTimeController,
                        decoration: InputDecoration(
                          suffix: Text("Select date"),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: Colors.grey.shade500,
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: Colors.grey.shade500,
                              width: 2,
                            ),
                          ),
                        ),
                        onTap: () {
                          showCupertinoModalPopup(
                            context: context,
                            builder: (BuildContext context) {
                              return Container(
                                height: 350,
                                color: CupertinoColors.systemBackground
                                    .resolveFrom(context),
                                child: CupertinoCalendar(
                                  mainColor: Colors.blue.shade500,
                                  mode: CupertinoCalendarMode.date,
                                  currentDateTime: DateTime(year, month, day),
                                  minimumDateTime: DateTime(2000),
                                  maximumDateTime: DateTime(2100),
                                  onDateTimeChanged: (newDate) {
                                    dateTimeController.text =
                                        "${newDate.day}/${newDate.month}/${newDate.year}";
                                  },
                                ),
                              );
                            },
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      CustomTextfield.textField(
                        controller: noteController,
                        label: "Enter Expense note",
                        hintText: "Note",
                        isNumber: false,
                        toValidate: false,
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Consumer<ExpenseProvider>(
                          builder: (context, provider, child) {
                            return Button.customButton(
                              callback: () async {
                                if (formKey.currentState!.validate()) {
                                  final expense = ExpenseModel(
                                    id: widget.toAdd ? null : widget.expense.id,
                                    title: titleController.text,
                                    amount: double.parse(amountController.text),
                                    category: category!,
                                    date: dateTimeController.text,
                                    note: noteController.text,
                                  );

                                  final bool? confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (context) {
                                      return DialogBox.customDialogBox(
                                        context: context,
                                        question: widget.toAdd
                                            ? "Do you want to add this expense?"
                                            : "Do you want to update this expense?",
                                        task: widget.toAdd ? 'Add' : "Update",
                                      );
                                    },
                                  );

                                  if (confirm == true) {
                                    final bool? result = widget.toAdd
                                        ? await provider.addExpense(expense)
                                        : await provider.updateExpense(expense);

                                    if (result == true) {
                                      if (widget.toAdd) {
                                        titleController.clear();
                                        amountController.clear();
                                        noteController.clear();
                                        clearCategory();
                                        dateTimeController.text =
                                            "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
                                      }

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(
                                                Icons.check_circle,
                                                color: Colors.green,
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                widget.toAdd
                                                    ? "Expense Added Successfully"
                                                    : "Expense Updated Successfully",
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(
                                                Icons.error,
                                                color: Colors.red,
                                              ),
                                              SizedBox(width: 10),
                                              Text("Error Occurred"),
                                            ],
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                }
                              },
                              task: widget.toAdd
                                  ? 'Add Expense'
                                  : 'Update Expense',
                              backColor: Colors.blue.shade500,
                              foreColor: Colors.white,
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Button.customButton(
                          callback: () {
                            titleController.clear();
                            amountController.clear();
                            noteController.clear();
                            clearCategory();
                            dateTimeController.text =
                                "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
                          },
                          task: 'Discard',
                          backColor: Colors.white,
                          foreColor: Colors.red.shade300,
                        ),
                      ),
                    ],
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
              child: CircleAvatar(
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

  void clearCategory() {
    category = null;
    setState(() {});
  }
}