import 'package:flutter/material.dart';
import '../model/expense.dart';

class ExpenseForm extends StatefulWidget {
  final Function(Expense) onSubmit;

  const ExpenseForm({super.key, required this.onSubmit});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  String _category = 'Makanan';

  void _save() {
    if (_titleController.text.isEmpty ||
        _amountController.text.isEmpty) return;

    final expense = Expense(
      title: _titleController.text,
      category: _category,
      amount: int.parse(_amountController.text),
      date: DateTime.now(), // ⬅️ OTOMATIS WAKTU
    );

    widget.onSubmit(expense);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Keterangan'),
          ),
          TextField(
            controller: _amountController,
            decoration: const InputDecoration(labelText: 'Jumlah'),
            keyboardType: TextInputType.number,
          ),
          DropdownButton<String>(
            value: _category,
            items: ['Makanan', 'Transport', 'Belanja', 'Lainnya']
                .map(
                  (e) => DropdownMenuItem(value: e, child: Text(e)),
                )
                .toList(),
            onChanged: (val) {
              setState(() {
                _category = val!;
              });
            },
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _save,
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
