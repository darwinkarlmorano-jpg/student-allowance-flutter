class SavingsGoal {
  SavingsGoal({required this.name, required this.target, this.saved = 0, String? id}) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  final String id;
  String name;
  double target;
  double saved;

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'target': target, 'saved': saved};

  factory SavingsGoal.fromJson(Map<String, dynamic> json) => SavingsGoal(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        target: (json['target'] as num? ?? 0).toDouble(),
        saved: (json['saved'] as num? ?? 0).toDouble(),
      );
}
