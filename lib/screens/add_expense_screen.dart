import 'package:flutter/material.dart';
import '../models/expense.dart';

class AddExpenseScreen extends StatefulWidget {

  final Expense? expense;

  const AddExpenseScreen({super.key,this.expense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String category = "Food";
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    if(widget.expense!=null){
      titleController.text = widget.expense!.title;
      amountController.text = widget.expense!.amount.toString();
      category = widget.expense!.category;
      selectedDate = widget.expense!.date;
    }
  }

  Future pickDate() async {

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if(date!=null){
      setState(() {
        selectedDate = date;
      });
    }
  }

  void saveExpense(){

    final title = titleController.text;
    final amount = double.tryParse(amountController.text) ?? 0;

    if(title.isEmpty || amount==0) return;

    final expense = Expense(
      title: title,
      category: category,
      amount: amount,
      date: selectedDate,
    );

    Navigator.pop(context,expense);
  }

  void clearFields(){
    titleController.clear();
    amountController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Row(
              children: [
                Expanded(
                  child: Text(
                    "Date: ${selectedDate.toString().split(" ")[0]}",
                  ),
                ),
                ElevatedButton(
                  onPressed: pickDate,
                  child: const Text("Select Date"),
                )
              ],
            ),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Amount"),
            ),

            DropdownButton<String>(
              value: category,
              items: const [

                DropdownMenuItem(
                    value:"Food",
                    child:Text("Food")),

                DropdownMenuItem(
                    value:"Travel",
                    child:Text("Travel")),

                DropdownMenuItem(
                    value:"Petrol",
                    child:Text("Petrol")),

                DropdownMenuItem(
                    value:"Shopping",
                    child:Text("Shopping")),
              ],

              onChanged:(value){
                setState(() {
                  category = value!;
                });
              },
            ),

            const SizedBox(height:20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  onPressed: saveExpense,
                  child: const Text("Save"),
                ),

                ElevatedButton(
                  onPressed: clearFields,
                  child: const Text("Clear"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}