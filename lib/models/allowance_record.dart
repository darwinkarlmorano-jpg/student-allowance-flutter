class AllowanceRecord {
  AllowanceRecord({required this.title, required this.category, required this.amount, required this.date, this.note = '', this.paid = false, String? id}) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  final String id;
  String title;
  String category;
  double amount;
  String date;
  String note;
  bool paid;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'amount': amount,
        'date': date,
        'note': note,
        'paid': paid,
      };

  factory AllowanceRecord.fromJson(Map<String, dynamic> json) => AllowanceRecord(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        category: json['category'] as String? ?? '',
        amount: (json['amount'] as num? ?? 0).toDouble(),
        date: json['date'] as String? ?? '',
        note: json['note'] as String? ?? '',
        paid: json['paid'] as bool? ?? false,
      );
}
