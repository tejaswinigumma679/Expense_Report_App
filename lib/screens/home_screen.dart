import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'add_expense_screen.dart';
import 'report_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Expense> expenses = [];

  double get totalExpense {
    double total = 0;
    for (var e in expenses) {
      total += e.amount;
    }
    return total;
  }

  void deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  void editExpense(int index) async {

    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpenseScreen(expense: expenses[index]),
      ),
    );

    if (updated != null) {
      setState(() {
        expenses[index] = updated;
      });
    }
  }

  void addExpense() async {

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddExpenseScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        expenses.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Report")),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              "Total Expense: ₹${totalExpense.toStringAsFixed(2)}",
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context,index){

                final exp = expenses[index];

                return Card(
                  child: ListTile(

                    title: Text(exp.title),
                    subtitle: Text("${exp.category} | ${exp.date.toLocal().toString().split(' ')[0]}"),

                    trailing: SizedBox(
                      width:120,
                      child: Row(
                        children: [

                          Text("₹${exp.amount}"),

                          IconButton(
                            icon: const Icon(Icons.edit,color:Colors.blue),
                            onPressed: ()=>editExpense(index),
                          ),

                          IconButton(
                            icon: const Icon(Icons.delete,color:Colors.red),
                            onPressed: ()=>deleteExpense(index),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              ElevatedButton(
                onPressed: addExpense,
                child: const Text("Add"),
              ),

              ElevatedButton(
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportScreen(expenses: expenses),
                    ),
                  );
                },
                child: const Text("Report"),
              )
            ],
          ),

          const SizedBox(height:10)
        ],
      ),
    );
  }
}