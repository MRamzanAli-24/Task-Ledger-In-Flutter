import 'package:expense_tracker/ui/screens/single_task.dart';
import 'package:expense_tracker/ui/widgets/task_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/task_provider.dart';
import '../widgets/dialog_box.dart';
import 'add_task.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  TextEditingController searchController = TextEditingController();
  String searchby = "All";
  bool? selectedStatus;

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
                    "Task",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const Spacer(),
                  FloatingActionButton.small(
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
              SizedBox(height: 12),
              Consumer<TaskProvider>(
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
                                  filterCategory: selectedStatus,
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
                                  value: "Due Date",
                                  child: Text("Due Date"),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  searchby = value!;
                                });
                                provider.updateSearch(
                                  query: searchController.text,
                                  filterType: searchby,
                                  filterCategory: selectedStatus,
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
                  Consumer<TaskProvider>(
                    builder: (context, provider, child) {
                      return Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              ChoiceChip(
                                label: Text(
                                  "All",
                                  style: TextStyle(
                                    color: selectedStatus == null
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                                selected: selectedStatus == null,
                                selectedColor: Colors.blue,
                                backgroundColor: Colors.white,
                                checkmarkColor: Colors.white,
                                onSelected: (selected) {
                                  setState(() {
                                    selectedStatus = null;
                                  });
                                  provider.updateSearch(
                                    query: searchController.text,
                                    filterType: searchby,
                                    filterCategory: selectedStatus,
                                  );
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    15,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              ChoiceChip(
                                label: Text(
                                  "Completed",
                                  style: TextStyle(
                                    color: selectedStatus == true
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                                selected: selectedStatus == true,
                                selectedColor: Colors.blue,
                                backgroundColor: Colors.white,
                                checkmarkColor: Colors.white,
                                onSelected: (selected) {
                                  setState(() {
                                    selectedStatus = true;
                                  });
                                  provider.updateSearch(
                                    query: searchController.text,
                                    filterType: searchby,
                                    filterCategory: selectedStatus,
                                  );
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    15,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              ChoiceChip(
                                label: Text(
                                  "Incomplete",
                                  style: TextStyle(
                                    color: selectedStatus == false
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                                selected: selectedStatus == false,
                                selectedColor: Colors.blue,
                                backgroundColor: Colors.white,
                                checkmarkColor: Colors.white,
                                onSelected: (selected) {
                                  setState(() {
                                    selectedStatus = false;
                                  });
                                  provider.updateSearch(
                                    query: searchController.text,
                                    filterType: searchby,
                                    filterCategory: selectedStatus,
                                  );
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 6),
              Expanded(
                child: Consumer<TaskProvider>(
                  builder: (ctx, provider, child) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (provider.taskList.isEmpty) {
                      return Center(
                        child: Text(
                          "No data found",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: provider.taskList.length,
                      itemBuilder: (ctx, index) {
                        final task = provider.taskList[index];

                        return Row(
                          children: [
                            Checkbox(
                              value: task.status,
                              onChanged: (value) {
                                provider.updateTaskStatus(task.id!, value!);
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
                                          SingleTask(task: task),
                                    ),
                                  );
                                },
                                child: TaskCard.card(
                                  task: task,
                                  context: ctx,

                                  editCallback: () async {
                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (dialogContext) {
                                        return DialogBox.customDialogBox(
                                          context: dialogContext,
                                          question:
                                              "Do you want to Update this Task?",
                                          task: 'Update',
                                        );
                                      },
                                    );

                                    if (result == true) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              AddTask(toAdd: false, task: task),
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
                                              "Do you want to delete this Task?",
                                          task: 'Delete',
                                          color: Colors.red,
                                        );
                                      },
                                    );

                                    if (result == true) {
                                      await provider.deleteTask(task);
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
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
