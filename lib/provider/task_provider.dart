import 'package:flutter/foundation.dart';

import '../data/db/db_helper.dart';
import '../data/models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> _taskList = [];
  String _searchQuery = '';
  bool _isLoading = false;
  int openTask=0;
  String _filterType = "All";
  bool? _filterCategory;

  List<TaskModel> get fullList=>_taskList;
  bool get isLoading => _isLoading;

  TaskProvider() {
    loadTask();
  }

  void updateSearch({
    required String query,
    required String filterType,
    bool? filterCategory,
  }) {
    _searchQuery = query;
    _filterType = filterType;
    _filterCategory = filterCategory;
    notifyListeners();
  }

  List<TaskModel> get taskList {
    return _taskList.where((task) {
      if (_filterCategory != null && task.status != _filterCategory) {
        return false;
      }
      if (_searchQuery.isEmpty) {
        return true;
      }

      switch (_filterType) {
        case "Title":
          return task.title.toLowerCase().contains(_searchQuery.toLowerCase());
        case "Due Date":
          return task.dueDate.toString().contains(_searchQuery);
        case "All":
        default:
          return task.title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
              task.dueDate.toString().contains(_searchQuery);
      }
    }).toList();
  }

  Future<void> loadTask() async {
    _isLoading = true;
    final db = await DbHelper.dbInstance.getDatabase();
    final data = await db.query(TaskModel.taskTable);
    _taskList = data.map((t) => TaskModel.fromMap(t)).toList();
    openTask= _taskList.where((task){
      return task.status==false;
    }).toList().length;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> updateTaskStatus(int id, bool status) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.rawUpdate(
      "UPDATE ${TaskModel.taskTable} SET ${TaskModel.taskStatus}=? WHERE ${TaskModel.taskId}=?;",
      [status ? 1 : 0, id],
    );
    await loadTask();
    return rowsEffected > 0;
  }

  Future<bool> addTask(TaskModel task) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.insert(TaskModel.taskTable, task.toMap());
    await loadTask();
    return rowsEffected > 0;
  }

  Future<bool> updateTask(TaskModel task) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.update(
      TaskModel.taskTable,
      task.toMap(),
      where: "${TaskModel.taskId}=?",
      whereArgs: [task.id],
    );
    await loadTask();
    return rowsEffected > 0;
  }

  Future<bool> deleteTask(TaskModel task) async {
    final db = await DbHelper.dbInstance.getDatabase();
    int rowsEffected = await db.delete(
      TaskModel.taskTable,
      where: "${TaskModel.taskId}=?",
      whereArgs: [task.id],
    );
    await loadTask();
    return rowsEffected > 0;
  }
}
