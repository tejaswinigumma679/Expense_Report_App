import 'package:flutter/material.dart';
import '../models/expense.dart';

class ReportScreen extends StatefulWidget {

  final List<Expense> expenses;

  const ReportScreen({super.key, required this.expenses});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {

  DateTime? fromDate;
  DateTime? toDate;

  String category = "All";

  List<Expense> filteredExpenses = [];

  bool noData = false;

  /// SELECT FROM DATE
  Future pickFromDate() async {

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        fromDate = date;
      });
    }
  }

  /// SELECT TO DATE
  Future pickToDate() async {

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        toDate = date;
      });
    }
  }

  /// FILTER REPORT
  void filterReport() {

    List<Expense> result = widget.expenses;

    if (fromDate != null) {
      result = result.where((e) =>
          e.date.isAfter(fromDate!.subtract(const Duration(days: 1)))).toList();
    }

    if (toDate != null) {
      result = result.where((e) =>
          e.date.isBefore(toDate!.add(const Duration(days: 1)))).toList();
    }

    if (category != "All") {
      result = result.where((e) => e.category == category).toList();
    }

    setState(() {
      filteredExpenses = result;
      noData = result.isEmpty;
    });

    if (result.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No data found in these dates")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Report")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// FROM DATE
            Row(
              children: [

                Expanded(
                  child: Text(
                    fromDate == null
                        ? "From Date"
                        : fromDate.toString().split(" ")[0],
                  ),
                ),

                ElevatedButton(
                  onPressed: pickFromDate,
                  child: const Text("Select"),
                )
              ],
            ),

            const SizedBox(height: 10),

            /// TO DATE
            Row(
              children: [

                Expanded(
                  child: Text(
                    toDate == null
                        ? "To Date"
                        : toDate.toString().split(" ")[0],
                  ),
                ),

                ElevatedButton(
                  onPressed: pickToDate,
                  child: const Text("Select"),
                )
              ],
            ),

            const SizedBox(height: 10),

            /// CATEGORY DROPDOWN
            DropdownButton<String>(
              value: category,
              items: const [

                DropdownMenuItem(
                    value: "All",
                    child: Text("All")),

                DropdownMenuItem(
                    value: "Food",
                    child: Text("Food")),

                DropdownMenuItem(
                    value: "Travel",
                    child: Text("Travel")),

                DropdownMenuItem(
                    value: "Petrol",
                    child: Text("Petrol")),

                DropdownMenuItem(
                    value: "Shopping",
                    child: Text("Shopping")),
              ],

              onChanged: (value) {
                setState(() {
                  category = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            /// SHOW REPORT BUTTON
            ElevatedButton(
              onPressed: filterReport,
              child: const Text("Show Report"),
            ),

            const SizedBox(height: 20),

            /// NO DATA MESSAGE
            if (noData)
              const Text(
                "No data found in these dates",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const SizedBox(height: 10),

            /// EXPENSE LIST
            Expanded(
              child: ListView.builder(
                itemCount: filteredExpenses.length,
                itemBuilder: (context, index) {

                  final exp = filteredExpenses[index];

                  return Card(
                    child: ListTile(
                      title: Text(exp.title),
                      subtitle: Text(
                        "${exp.category} | ${exp.date.toString().split(" ")[0]}",
                      ),
                      trailing: Text("₹${exp.amount}"),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}