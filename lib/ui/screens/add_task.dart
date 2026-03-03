import 'package:cupertino_calendar_picker/cupertino_calendar_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/task_model.dart';
import '../../provider/expense_provider.dart';
import '../../provider/task_provider.dart';
import '../widgets/button.dart';
import '../widgets/custom_drop_down_textfield.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/dialog_box.dart';

class AddTask extends StatefulWidget {
  final toAdd;
  final task;

  AddTask({required bool this.toAdd, TaskModel? this.task});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();

  TextEditingController descController = TextEditingController();

  TextEditingController dateTimeController = TextEditingController();
  bool status = false;
  int month = DateTime.now().month;
  int day = DateTime.now().day;
  int year = DateTime.now().year;

  int? selectedExpenseId;

  void setData() {
    titleController.text = widget.task.title;
    descController.text = widget.task.desc;
    dateTimeController.text = widget.task.dueDate;
    List<String> parts = widget.task.dueDate.split("/");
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
    descController.dispose();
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
                      widget.toAdd ? "Add Task" : "Update Task",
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
                        label: "Enter Task Title",
                        hintText: "Title",
                        errorText: '* Please enter Task Title',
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
                          suffix: Text("Select due date"),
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
                      Consumer<ExpenseProvider>(
                        builder: (ctxProvider, provider, child) {
                          final expenses = provider.fullList;
                          if (expenses.isEmpty) {
                            return Container(
                              width: double.infinity,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: Colors.grey.shade500,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "No expenses available",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          }
                          return Row(
                            children: [
                              Expanded(
                                child: CustomDropDownTextfield.textField(
                                  label: "Select Expense",
                                  hintText: "Expense",
                                  itemList: expenses
                                      .map(
                                        (item) => DropdownMenuItem<String>(
                                          value: item.id.toString(),
                                          child: Row(
                                            children: [
                                              Text(item.title),
                                              Spacer(),
                                              Text(item.amount.toString()),
                                            ],
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedExpenseId = int.parse(value!);
                                    });
                                  },
                                  value: selectedExpenseId?.toString(),
                                  errorText: "Please select an expense",
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.cancel,
                                  color: Colors.grey.shade700,
                                  size: 25,
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedExpenseId = null;
                                  });
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      CustomTextfield.textField(
                        controller: descController,
                        label: "Enter Task Description",
                        hintText: "Description",
                        isNumber: false,
                        toValidate: false,
                      ),
                      Row(
                        children: [
                          Text(
                            "Have You Completed the task",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Spacer(),
                          Checkbox(
                            checkColor: Colors.white,
                            activeColor: Colors.green,
                            value: status,
                            onChanged: (value) {
                              setState(() {
                                status = value!;
                              });
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Consumer<TaskProvider>(
                          builder: (context, provider, child) {
                            return Button.customButton(
                              callback: () async {
                                if (formKey.currentState!.validate()) {
                                  final task = TaskModel(
                                    id: widget.toAdd ? null : widget.task.id,
                                    title: titleController.text,
                                    dueDate: dateTimeController.text,
                                    desc: descController.text,
                                    status: status,
                                    expenseId: selectedExpenseId,
                                  );
                                  print(task.status);
                                  final bool? confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (context) {
                                      return DialogBox.customDialogBox(
                                        context: context,
                                        question: widget.toAdd
                                            ? "Do you want to add this Task?"
                                            : "Do you want to update this Task?",
                                        task: widget.toAdd ? 'Add' : "Update",
                                      );
                                    },
                                  );

                                  if (confirm == true) {
                                    final bool? result = widget.toAdd
                                        ? await provider.addTask(task)
                                        : await provider.updateTask(task);

                                    if (result == true) {
                                      if (widget.toAdd) {
                                        titleController.clear();
                                        descController.clear();
                                        selectedExpenseId = null;
                                        status = false;
                                        dateTimeController.text =
                                            "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
                                        setState(() {});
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
                                                    ? "Task Added Successfully"
                                                    : "Task Updated Successfully",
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
                              task: widget.toAdd ? 'Add Task' : 'Update Task',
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
                            descController.clear();
                            selectedExpenseId = null;
                            status = false;
                            dateTimeController.text =
                                "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
                            setState(() {});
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
