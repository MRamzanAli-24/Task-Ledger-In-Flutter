import 'package:expense_tracker/ui/screens/task_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../provider/bottom_navigator_provider.dart';
import 'expense_screen.dart';
import 'home_page.dart';
import 'income_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _screenList = [
    HomePage(),
    IncomeScreen(),
    ExpenseScreen(),
    TaskScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<BottomNavProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          extendBody: true,
          body: _screenList[provider.currentIndex],
          bottomNavigationBar: Container(
            margin: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: BottomNavigationBar(
                backgroundColor: Colors.white,
                elevation: 0,
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.home),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: FaIcon(FontAwesomeIcons.sackDollar),
                    label: "Income",
                  ),
                  BottomNavigationBarItem(
                    icon: FaIcon(FontAwesomeIcons.receipt),
                    label: "Expense",
                  ),
                  BottomNavigationBarItem(
                    icon: FaIcon(FontAwesomeIcons.tasks),
                    label: "Task",
                  ),
                ],
                currentIndex: provider.currentIndex,
                onTap: (index) {
                  setState(() {
                    provider.currentIndex = index;
                  });
                },
                selectedItemColor: Colors.blue,
                unselectedItemColor: Colors.grey.shade500,
              ),
            ),
          ),
        );
      },
    );
  }
}
