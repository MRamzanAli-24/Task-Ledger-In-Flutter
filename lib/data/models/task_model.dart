
class TaskModel {
  int ?id;
  String title;
  String desc;
  String dueDate;
  bool status;
  int? expenseId;

  static String taskTable = "Task";
  static String taskId = "Id";
  static String taskTitle = "Title";
  static String taskDesc = "Description";
  static String taskDate = "Due_Date";
  static String taskStatus = "Status";
  static String expenseIdFK = "Expense_Id";

  TaskModel({
    this.id,
    required this.title,
    required this.desc,
    required this.dueDate,
    required this.status,
    this.expenseId,
  });

  Map<String, dynamic> toMap() {
    return {
      taskTitle: title,
      taskDesc: desc,
      taskDate: dueDate,
      taskStatus: status?1:0,
      expenseIdFK: expenseId,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> row) {
    return TaskModel(
      id: row[taskId],
      title: row[taskTitle],
      desc: row[taskDesc],
      dueDate: row[taskDate],
      status: row[taskStatus]==1?true:false,
      expenseId: row[expenseIdFK],
    );
  }
}
