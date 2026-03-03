
class IncomeModel {
  int? id;
  String title;
  double amount;
  String source;
  String date;
  String? note;

  static String incomeTable = "Income";
  static String incomeId = "Id";
  static String incomeTitle = "Title";
  static String incomeAmount = "Amount";
  static String incomeSource = "Source";
  static String incomeDate = "Date";
  static String incomeNote = "Note";

  IncomeModel({
    this.id,
    required this.title,
    required this.amount,
    required this.source,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      incomeId: id,
      incomeTitle: title,
      incomeAmount: amount,
      incomeSource: source,
      incomeDate: date,
      incomeNote: note,
    };
  }

  factory IncomeModel.fromMap(Map<String, dynamic> row) {
    return IncomeModel(
      id: row[incomeId],
      title: row[incomeTitle],
      amount: row[incomeAmount],
      source: row[incomeSource],
      date: row[incomeDate],
      note: row[incomeNote],
    );
  }
}
