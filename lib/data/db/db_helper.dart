import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/expense_model.dart';
import '../models/income_model.dart';
import '../models/task_model.dart';

class DbHelper {
  DbHelper._();

  String databaseName = "Expense_Task.db";
  static final dbInstance = DbHelper._();
  Database? database;

  Future<Database> getDatabase() async {
    database ??= await openDB();
    return database!;
  }

  Future<Database> openDB() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String dbPath = join(directory.path, databaseName);
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute("PRAGMA foreign_keys = ON");
        await db.execute(
          "create table ${IncomeModel.incomeTable} (${IncomeModel.incomeId} INTEGER PRIMARY KEY AUTOINCREMENT,${IncomeModel.incomeTitle} TEXT,${IncomeModel.incomeAmount} REAL,${IncomeModel.incomeSource} TEXT, ${IncomeModel.incomeDate} TEXT,${IncomeModel.incomeNote} TEXT);",
        );
        await db.execute(
          "create table ${ExpenseModel.expenseTable} (${ExpenseModel.expenseId} INTEGER PRIMARY KEY AUTOINCREMENT, ${ExpenseModel.expenseTitle} TEXT,${ExpenseModel.expenseAmount} REAL,${ExpenseModel.expenseCategory} TEXT,${ExpenseModel.expenseDate} TEXT,${ExpenseModel.expenseNote} TEXT);",
        );
        await db.execute(
          "create table ${TaskModel.taskTable}(${TaskModel.taskId} INTEGER PRIMARY KEY AUTOINCREMENT, ${TaskModel.taskTitle} TEXT, ${TaskModel.taskDesc} TEXT, ${TaskModel.taskDate} TEXT, ${TaskModel.taskStatus} INTEGER, ${TaskModel.expenseIdFK} INTEGER,FOREIGN KEY(${TaskModel.expenseIdFK}) REFERENCES ${ExpenseModel.expenseTable}(${ExpenseModel.expenseId}) ON DELETE SET NULL);",
        );
      },
    );
  }
}
