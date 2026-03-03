import 'package:expense_tracker/provider/income_provider.dart';
import 'package:expense_tracker/ui/screens/add_income.dart';
import 'package:expense_tracker/ui/screens/single_income.dart';
import 'package:expense_tracker/ui/widgets/income_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/dialog_box.dart';

class IncomeScreen extends StatefulWidget {
  const IncomeScreen({Key? key}) : super(key: key);

  @override
  _IncomeScreenState createState() => _IncomeScreenState();
}

class _IncomeScreenState extends State<IncomeScreen> {
  TextEditingController searchController = TextEditingController();
  String searchby="All";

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
                    "Income",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const Spacer(),
                  FloatingActionButton.small(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddIncome(toAdd: true),
                        ),
                      );
                    },
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Consumer<IncomeProvider>(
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
                                  value: "Amount",
                                  child: Text("Amount"),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  searchby = value!;
                                });
                                provider.updateSearch(
                                  query: searchController.text,
                                  filterType: searchby,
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

              const SizedBox(height: 12),

              Expanded(
                child: Consumer<IncomeProvider>(
                  builder: (ctx, provider, child) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator(color: Colors.blue,),);
                    }

                    if (provider.incomeList.isEmpty) {
                      return Center(
                        child: Text(
                          "No data found",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: provider.incomeList.length,
                      itemBuilder: (ctx, index) {
                        final income = provider.incomeList[index];

                        return InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SingleIncome(income: income)));
                          },
                          child: IncomeCard.card(
                            income: income,
                            context: ctx,

                            editCallback: () async {
                              final result = await showDialog<bool>(
                                context: context,
                                builder: (dialogContext) {
                                  return DialogBox.customDialogBox(
                                    context: dialogContext,
                                    question: "Do you want to Update this income?",
                                    task: 'Update',
                                  );
                                },
                              );

                              if (result == true) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddIncome(toAdd: false, income: income),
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
                                        "Do you want to delete this income?",
                                    task: 'Delete',
                                    color: Colors.red
                                  );
                                },
                              );

                              if (result == true) {
                                await provider.deleteIncome(income);
                              }
                            },
                          ),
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
