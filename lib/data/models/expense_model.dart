
class ExpenseModel {
  int ?id;
  String title;
  double amount;
  String category;
  String date;
  String? note;

  static String expenseTable = "Expense";
  static String expenseId = "Id";
  static String expenseTitle = "Title";
  static String expenseAmount = "Amount";
  static String expenseCategory = "Category";
  static String expenseDate = "Date";
  static String expenseNote = "Note";


  ExpenseModel({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      expenseId: id,
      expenseTitle: title,
      expenseAmount: amount,
      expenseCategory: category,
      expenseDate: date,
      expenseNote: note,
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> row) {
    return ExpenseModel(
      id: row[expenseId],
      title: row[expenseTitle],
      amount: row[expenseAmount],
      category: row[expenseCategory],
      date: row[expenseDate],
      note: row[expenseNote],
    );
  }
}
