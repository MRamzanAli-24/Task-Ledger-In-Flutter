import 'dart:math';

import 'package:expense_tracker/data/db/db_helper.dart';
import 'package:expense_tracker/data/models/expense_model.dart';
import 'package:flutter/cupertino.dart';

class ExpenseProvider extends ChangeNotifier {
  List<ExpenseModel> _expenseList = [];
  String _searchQuery = '';
  bool _isLoading = false;
  double spent=0;
  double totalExpense=0;
  String _filterType = "All";
  String? _filterCategory;

  bool get isLoading => _isLoading;

  ExpenseProvider() {
    loadExpense();
  }
  String? get filterCategory => _filterCategory;
  void updateSearch({
    required String query,
    required String filterType,
    String? filterCategory,
  }) {
    _searchQuery = query;
    _filterType = filterType;
    _filterCategory = filterCategory;
    notifyListeners();
  }
  List<ExpenseModel> get fullList=>_expenseList;
  List<ExpenseModel> get expenseList {
    return _expenseList.where((expense) {
      if (_filterCategory != null && expense.category != _filterCategory) {
        return false;
      }
      if (_searchQuery.isEmpty) {
        return true;
      }

      switch (_filterType) {
        case "Title":
          return expense.title.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
        case "Amount":
          return expense.amount.toString().contains(_searchQuery);
        case "All":
        default:
          return expense.title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
              expense.amount.toString().contains(_searchQuery);
      }
    }).toList();
  }

  Future<void> loadExpense() async {
    _isLoading = true;
    final db = await DbHelper.dbInstance.getDatabase();
    final data = await db.query(ExpenseModel.expenseTable);
    _expenseList = data.map((e) => ExpenseModel.fromMap(e)).toList();
    int currentMonth = DateTime.now().month;
    int currentYear = DateTime.now().year;

    final monthIncomes = _expenseList.where((expense) {
      final parts = expense.date.split('/');
      if (parts.length != 3) return false;
      int day = int.tryParse(parts[0]) ?? 0;
      int month = int.tryParse(parts[1]) ?? 0;
      int year = int.tryParse(parts[2]) ?? 0;
      return month == currentMonth && year == currentYear;
    }).toList();

    spent = monthIncomes.fold(0.0, (sum, income) => sum + income.amount);
    totalExpense = _expenseList.fold(0.0, (sum, income) => sum + income.amount);
    _isLoading = false;
    _searchQuery = '';
    notifyListeners();
  }

  Future<bool> addExpense(ExpenseModel expense) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.insert(
      ExpenseModel.expenseTable,
      expense.toMap(),
    );
    await loadExpense();
    return rowsEffected > 0;
  }

  Future<bool> updateExpense(ExpenseModel expense) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.update(
      ExpenseModel.expenseTable,
      expense.toMap(),
      where: "${ExpenseModel.expenseId}=?",
      whereArgs: [expense.id],
    );
    await loadExpense();
    return rowsEffected > 0;
  }

  Future<bool> deleteExpense(ExpenseModel expense) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.delete(
      ExpenseModel.expenseTable,
      where: "${ExpenseModel.expenseId}=?",
      whereArgs: [expense.id],
    );
    await loadExpense();
    return rowsEffected > 0;
  }
}
