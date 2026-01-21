class Expense {
  final String title;
  final String category;
  final int amount;
  final DateTime date;

  Expense({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
  });

  // SIMPAN KE MAP (HIVE)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'amount': amount,
      'date': date.toIso8601String(),
    };
  }

  // AMBIL DARI MAP
  factory Expense.fromMap(Map map) {
    return Expense(
      title: map['title'],
      category: map['category'],
      amount: map['amount'],
      date: DateTime.parse(map['date']),
    );
  }
}
