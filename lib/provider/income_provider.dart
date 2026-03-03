import 'package:expense_tracker/data/db/db_helper.dart';
import 'package:expense_tracker/data/models/income_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';

class IncomeProvider extends ChangeNotifier {
  List<IncomeModel> _incomeList = [];
  String _searchQuery = '';
  bool _isLoading = false;
  double budget = 0;
  double totalIncome=0;
  String _filterType = "All";

  bool get isLoading => _isLoading;

  IncomeProvider() {
    loadIncome();
  }

  List<IncomeModel> get fullList => _incomeList;

  void updateSearch({required String query, required String filterType}) {
    _searchQuery = query;
    _filterType = filterType;
    notifyListeners();
  }

  List<IncomeModel> get incomeList {
    if (_searchQuery.isEmpty) return _incomeList;

    return _incomeList.where((income) {
      switch (_filterType) {
        case "All":
          return income.title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
              income.amount.toString().contains(_searchQuery);
        case "Title":
          return income.title.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
        case "Amount":
          return income.amount.toString().contains(_searchQuery);
        default:
          return true;
      }
    }).toList();
  }

  Future<void> loadIncome() async {
    _isLoading = true;
    notifyListeners();
    final db = await DbHelper.dbInstance.getDatabase();
    final data = await db.query(IncomeModel.incomeTable);
    _incomeList = data.map((i) => IncomeModel.fromMap(i)).toList();
    int currentMonth = DateTime.now().month;
    int currentYear = DateTime.now().year;

    final monthIncomes = _incomeList.where((income) {
      final parts = income.date.split('/');
      if (parts.length != 3) return false;
      int day = int.tryParse(parts[0]) ?? 0;
      int month = int.tryParse(parts[1]) ?? 0;
      int year = int.tryParse(parts[2]) ?? 0;
      return month == currentMonth && year == currentYear;
    }).toList();

    budget = monthIncomes.fold(0.0, (sum, income) => sum + income.amount);
    totalIncome = _incomeList.fold(0.0, (sum, income) => sum + income.amount);
    _isLoading = false;
    _searchQuery = '';
    notifyListeners();
  }

  Future<bool> addIncome(IncomeModel income) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.insert(IncomeModel.incomeTable, income.toMap());
    await loadIncome();
    return rowsEffected > 0;
  }

  Future<bool> updateIncome(IncomeModel income) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.update(
      IncomeModel.incomeTable,
      income.toMap(),
      where: "${IncomeModel.incomeId}=?",
      whereArgs: [income.id],
    );
    await loadIncome();
    return rowsEffected > 0;
  }

  Future<bool> deleteIncome(IncomeModel income) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.delete(
      IncomeModel.incomeTable,
      where: "${IncomeModel.incomeId}=?",
      whereArgs: [income.id],
    );
    await loadIncome();
    return rowsEffected > 0;
  }
}
