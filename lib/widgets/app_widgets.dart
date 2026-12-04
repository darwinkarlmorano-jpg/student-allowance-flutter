import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/allowance_record.dart';
import '../services/app_data.dart';

class EmptyState extends StatelessWidget {
  const EmptyState(this.message, {super.key});
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
        child: Column(children: [
          Container(width: 64, height: 64, decoration: BoxDecoration(color: appGreen.withOpacity(.09), shape: BoxShape.circle), child: const Icon(Icons.inbox_outlined, color: appGreen, size: 30)),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.4)),
        ]),
      );
}

class RaisedShortcut extends StatelessWidget {
  const RaisedShortcut({super.key, required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Column(children: [
          Container(height: 54, width: 58, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE7E9E4)), boxShadow: [BoxShadow(color: appNavy.withOpacity(.08), blurRadius: 9, offset: const Offset(0, 4))]), child: Icon(icon, color: appGreen, size: 24)),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: appNavy, fontWeight: FontWeight.w600)),
        ]),
      );
}

class RecordTile extends StatelessWidget {
  const RecordTile({super.key, required this.record, required this.type, required this.data, required this.onEdit});
  final AllowanceRecord record;
  final String type;
  final AppData data;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final list = type == 'Bills' ? data.bills : type == 'Subscriptions' ? data.subscriptions : data.expenses;
    return Card(margin: const EdgeInsets.only(bottom: 9), child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      leading: CircleAvatar(backgroundColor: appGreen.withOpacity(.10), child: Icon(type == 'Expenses' ? categoryIcon(record.category) : type == 'Bills' ? Icons.receipt_long : Icons.autorenew, color: appGreen, size: 20)),
      title: Text(record.title, style: const TextStyle(fontWeight: FontWeight.w700, color: appNavy)),
      subtitle: Text('${record.category} · ${record.date}${type == 'Expenses' ? '' : ' · ${record.paid ? 'Paid' : 'Unpaid'}'}'),
      trailing: SizedBox(width: type == 'Expenses' ? 112 : 124, child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
        Flexible(child: Text('₱${record.amount.toStringAsFixed(2)}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, color: appNavy))),
        PopupMenuButton<String>(tooltip: 'More actions', onSelected: (action) async {
          if (action == 'edit') onEdit();
          if (action == 'paid') { record.paid = !record.paid; await data.save(); }
          if (action == 'delete') await confirmDelete(context, () => data.removeRecord(list, record.id));
        }, itemBuilder: (_) => [if (type != 'Expenses') PopupMenuItem(value: 'paid', child: Text(record.paid ? 'Mark unpaid' : 'Mark paid')), const PopupMenuItem(value: 'edit', child: Text('Edit')), const PopupMenuItem(value: 'delete', child: Text('Delete'))]),
      ])),
      onTap: onEdit,
    ));
  }
}

IconData categoryIcon(String category) => switch (category) {'Food' => Icons.restaurant, 'Transport' => Icons.directions_bus, 'School' => Icons.menu_book, _ => Icons.shopping_bag_outlined};

Future<void> confirmDelete(BuildContext context, Future<void> Function() remove) async {
  final confirm = await showDialog<bool>(context: context, builder: (context) => AlertDialog(title: const Text('Delete this item?'), content: const Text('This cannot be undone.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete'))]));
  if (confirm == true) await remove();
}
