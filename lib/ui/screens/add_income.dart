import 'package:expense_tracker/data/models/income_model.dart';
import 'package:expense_tracker/provider/income_provider.dart';
import 'package:expense_tracker/ui/widgets/custom_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_calendar_picker/cupertino_calendar_picker.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../widgets/button.dart';
import '../widgets/dialog_box.dart';

class AddIncome extends StatefulWidget {
  final toAdd;
  final income;

  AddIncome({required bool this.toAdd, IncomeModel? this.income});

  @override
  State<AddIncome> createState() => _AddIncomeState();
}

class _AddIncomeState extends State<AddIncome> {
  final formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();

  TextEditingController amountController = TextEditingController();

  TextEditingController sourceController = TextEditingController();

  TextEditingController noteController = TextEditingController();

  TextEditingController dateTimeController = TextEditingController();
  int month = DateTime.now().month;
  int day = DateTime.now().day;
  int year = DateTime.now().year;

  void setData() {
    titleController.text = widget.income.title;
    amountController.text = widget.income.amount.toString();
    sourceController.text = widget.income.source;
    noteController.text = widget.income.note ?? "";
    dateTimeController.text = widget.income.date;
    List<String> parts = widget.income.date.split("/");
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
                      widget.toAdd ? "Add Income" : "Update Income",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextfield.textField(
                        controller: titleController,
                        label: "Enter Income Title",
                        hintText: "Title",
                        errorText: '* Please enter Income Title',
                        isNumber: false,
                        toValidate: true,
                      ),
                      SizedBox(height: 10),
                      CustomTextfield.textField(
                        controller: amountController,
                        label: "Enter Income Amount",
                        hintText: "Amount",
                        errorText: '* Please enter Income Amount',
                        isNumber: true,
                        toValidate: true,
                      ),
                      SizedBox(height: 10),
                      CustomTextfield.textField(
                        controller: sourceController,
                        label: "Enter Income Source",
                        hintText: "Source",
                        errorText: '* Please enter Income Source',
                        isNumber: false,
                        toValidate: true,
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
                        label: "Enter Income note",
                        hintText: "Note",
                        errorText: '* Please enter Income Amount',
                        isNumber: false,
                        toValidate: false,
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Consumer<IncomeProvider>(
                          builder: (context, provider, child) {
                            return Button.customButton(
                              callback: () async {
                                if (formKey.currentState!.validate()) {
                                  final income = IncomeModel(
                                    id: widget.toAdd ? null : widget.income.id,
                                    title: titleController.text,
                                    amount: double.parse(amountController.text),
                                    source: sourceController.text,
                                    date: dateTimeController.text,
                                    note: noteController.text,
                                  );

                                  final bool? confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (context) {
                                      return DialogBox.customDialogBox(
                                        context: context,
                                        question: widget.toAdd
                                            ? "Do you want to add this income?"
                                            : "Do you want to update this income?",
                                        task: widget.toAdd ? 'Add' : "Update",
                                      );
                                    },
                                  );

                                  if (confirm == true) {
                                    final bool? operationResult = widget.toAdd
                                        ? await provider.addIncome(income)
                                        : await provider.updateIncome(income);

                                    if (operationResult == true) {

                                      if (widget.toAdd) {
                                        titleController.clear();
                                        amountController.clear();
                                        noteController.clear();
                                        sourceController.clear();
                                        dateTimeController.text =
                                        "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
                                      }

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(Icons.check_circle, color: Colors.green),
                                              SizedBox(width: 5),
                                              Text(widget.toAdd
                                                  ? "Income Added Successfully"
                                                  : "Income Updated Successfully"),
                                            ],
                                          ),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(Icons.error, color: Colors.red),
                                              SizedBox(width: 5),
                                              Text("Operation Failed"),
                                            ],
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                }
                              },
                              task: widget.toAdd
                                  ? 'Add Income'
                                  : 'Update Income',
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
                            sourceController.clear();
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
}
