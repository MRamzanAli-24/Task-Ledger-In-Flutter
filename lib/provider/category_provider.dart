import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryProvider extends ChangeNotifier {
  String _listKey = "CategoryName";
  List<String> list = [];
  CategoryProvider(){
    getList();
  }
  Future<void> getList() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    list = pref.getStringList(_listKey) ?? [];
    notifyListeners();
  }

  Future<void> addToList(String value) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    list.add(value);
    await pref.setStringList(_listKey, list);
    notifyListeners();
  }

  Future<void> removeFromList(String value) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    list.remove(value);
    await pref.setStringList(_listKey, list);
    notifyListeners();
  }
}