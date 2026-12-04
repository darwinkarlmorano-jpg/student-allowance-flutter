import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/allowance_record.dart';
import '../models/savings_goal.dart';
import '../services/app_data.dart';
import '../services/auth_service.dart';
import '../widgets/app_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.data, required this.goTo});
  final AppData data;
  final ValueChanged<int> goTo;

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(18, 14, 18, 24), children: [
        Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFFE4ECE3), borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Color(0x1426352E), blurRadius: 0, offset: Offset(0, 3))]), child: Center(child: Text(data.name.isEmpty ? '?' : data.name[0].toUpperCase(), style: const TextStyle(color: appGreen, fontWeight: FontWeight.w900, fontSize: 19)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Welcome back,', style: TextStyle(color: Colors.black54, fontSize: 13)), Text(data.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: appNavy))])),
          IconButton(onPressed: () => goTo(3), icon: const Icon(Icons.notifications_none_rounded, color: appGreen)),
        ]),
        const SizedBox(height: 18),
        _BalanceCard(data: data),
        const SizedBox(height: 22),
        const Text('Quick actions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: appNavy)),
        const SizedBox(height: 13),
        Row(children: [
          Expanded(child: RaisedShortcut(icon: Icons.add_card_rounded, label: 'Add expense', onTap: () => showRecordForm(context, data, 'Expenses'))),
          Expanded(child: RaisedShortcut(icon: Icons.receipt_long_rounded, label: 'Bills', onTap: () => _push(context, RecordsPage(data: data, type: 'Bills')))),
          Expanded(child: RaisedShortcut(icon: Icons.autorenew_rounded, label: 'Subscriptions', onTap: () => _push(context, RecordsPage(data: data, type: 'Subscriptions')))),
          Expanded(child: RaisedShortcut(icon: Icons.savings_rounded, label: 'Savings', onTap: () => goTo(2))),
        ]),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Recent expenses', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: appNavy)), TextButton(onPressed: () => goTo(1), child: const Text('See all'))]),
        if (data.expenses.isEmpty) const EmptyState('No expenses recorded yet. Add one to see your spending here.') else ...data.expenses.take(4).map((record) => RecordTile(record: record, type: 'Expenses', data: data, onEdit: () => showRecordForm(context, data, 'Expenses', existing: record))),
      ]);
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.data});
  final AppData data;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF719779), appGreen, Color(0xFF345741)]), borderRadius: BorderRadius.circular(24), boxShadow: const [BoxShadow(color: Color(0x33426B55), blurRadius: 18, offset: Offset(0, 9))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('AVAILABLE BALANCE', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.1, fontWeight: FontWeight.bold)), Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withOpacity(.15), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 20))]),
          const SizedBox(height: 8),
          Text('₱${data.balance.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 31)),
          const SizedBox(height: 16),
          ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: data.allowance <= 0 ? 0 : (data.balance / data.allowance).clamp(0, 1), minHeight: 7, color: const Color(0xFFE5EACD), backgroundColor: Colors.white24)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Monthly allowance', style: TextStyle(color: Colors.white70, fontSize: 12)), Text('₱${data.allowance.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))]),
        ]),
      );
}

void _push(BuildContext context, Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));

class RecordsPage extends StatefulWidget {
  const RecordsPage({super.key, required this.data, required this.type});
  final AppData data;
  final String type;
  @override State<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends State<RecordsPage> {
  String _filter = 'All';
  List<AllowanceRecord> get _source => widget.type == 'Bills' ? widget.data.bills : widget.type == 'Subscriptions' ? widget.data.subscriptions : widget.data.expenses;
  @override
  Widget build(BuildContext context) {
    final categories = widget.type == 'Expenses' ? ['All', 'Food', 'Transport', 'School', 'Other'] : ['All', 'Paid', 'Unpaid'];
    final items = _source.where((record) => _filter == 'All' || (widget.type == 'Expenses' ? record.category == _filter : record.paid == (_filter == 'Paid'))).toList();
    return Scaffold(
      appBar: AppBar(title: Text(widget.type), actions: [IconButton(tooltip: 'Add', onPressed: () => showRecordForm(context, widget.data, widget.type), icon: const Icon(Icons.add_circle_outline, size: 27))]),
      body: Column(children: [
        SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: categories.map((category) => Padding(padding: const EdgeInsets.only(right: 7), child: ChoiceChip(label: Text(category), selected: _filter == category, onSelected: (_) => setState(() => _filter = category)))).toList())),
        Expanded(child: items.isEmpty ? EmptyState('No ${widget.type.toLowerCase()} found. Use + to add your first one.') : ListView(padding: const EdgeInsets.all(14), children: items.map((record) => RecordTile(record: record, type: widget.type, data: widget.data, onEdit: () => showRecordForm(context, widget.data, widget.type, existing: record))).toList())),
      ]),
      floatingActionButton: FloatingActionButton.extended(backgroundColor: appGreen, foregroundColor: Colors.white, elevation: 4, onPressed: () => showRecordForm(context, widget.data, widget.type), icon: const Icon(Icons.add), label: Text('Add ${widget.type == 'Expenses' ? 'expense' : widget.type == 'Bills' ? 'bill' : 'subscription'}')),
    );
  }
}

Future<void> showRecordForm(BuildContext context, AppData data, String type, {AllowanceRecord? existing}) async {
  final title = TextEditingController(text: existing?.title);
  final amount = TextEditingController(text: existing?.amount.toString());
  final note = TextEditingController(text: existing?.note);
  String category = existing?.category ?? (type == 'Expenses' ? 'Food' : type == 'Bills' ? 'Utilities' : 'Streaming');
  DateTime date = DateTime.now();
  if (existing != null) {
    final parts = existing.date.split('/');
    if (parts.length == 3) date = DateTime.tryParse('${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}') ?? date;
  }
  String dateLabel() => '${date.day}/${date.month}/${date.year}';
  final categories = type == 'Expenses' ? ['Food', 'Transport', 'School', 'Other'] : type == 'Bills' ? ['Utilities', 'Internet', 'Phone', 'Rent', 'Other'] : ['Streaming', 'Education', 'Music', 'Other'];
  final result = await showDialog<AllowanceRecord>(context: context, builder: (dialogContext) => StatefulBuilder(builder: (dialogContext, update) => AlertDialog(
        title: Text('${existing == null ? 'Add' : 'Edit'} ${type == 'Expenses' ? 'expense' : type == 'Bills' ? 'bill' : 'subscription'}'),
        content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: title, textCapitalization: TextCapitalization.sentences, decoration: const InputDecoration(labelText: 'Name / description')),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(value: category, decoration: const InputDecoration(labelText: 'Category'), items: categories.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(), onChanged: (value) => update(() => category = value ?? category)),
          const SizedBox(height: 10),
          TextField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Amount', prefixText: '₱ ')),
          const SizedBox(height: 10),
          TextField(controller: note, decoration: const InputDecoration(labelText: 'Note (optional)')),
          ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.calendar_today_outlined), title: Text(dateLabel()), onTap: () async { final picked = await showDatePicker(context: dialogContext, initialDate: date, firstDate: DateTime(2020), lastDate: DateTime(2035)); if (picked != null) update(() => date = picked); }),
        ])),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')), FilledButton(onPressed: () {
          final value = double.tryParse(amount.text);
          if (title.text.trim().isEmpty || value == null || value <= 0) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add a name and a valid amount.'))); return; }
          Navigator.pop(dialogContext, AllowanceRecord(id: existing?.id, title: title.text.trim(), category: category, amount: value, date: dateLabel(), note: note.text.trim(), paid: existing?.paid ?? false));
        }, child: Text(existing == null ? 'Save' : 'Update'))],
      )));
  if (result != null) {
    final list = type == 'Bills' ? data.bills : type == 'Subscriptions' ? data.subscriptions : data.expenses;
    if (existing == null) { await data.addRecord(list, result); }
    else { final index = list.indexWhere((item) => item.id == existing.id); if (index >= 0) list[index] = result; await data.save(); }
  }
}

class SavingsPage extends StatelessWidget {
  const SavingsPage({super.key, required this.data});
  final AppData data;
  @override
  Widget build(BuildContext context) {
    final total = data.goals.fold<double>(0, (sum, goal) => sum + goal.saved);
    return Scaffold(appBar: AppBar(title: const Text('Savings goals'), actions: [IconButton(tooltip: 'Add goal', onPressed: () => _goalDialog(context, data), icon: const Icon(Icons.add_circle_outline))]), body: ListView(padding: const EdgeInsets.all(16), children: [
      Card(child: Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFE4ECE0), Colors.white]), borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('TOTAL SAVED', style: TextStyle(color: Colors.black54, fontSize: 12, letterSpacing: 1)), const SizedBox(height: 7), Text('₱${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: appNavy))]))),
      const SizedBox(height: 18), const Text('My goals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: appNavy)), const SizedBox(height: 9),
      if (data.goals.isEmpty) const EmptyState('Create a savings goal and watch your progress grow.'),
      ...data.goals.map((goal) => _GoalCard(goal: goal, data: data)),
      OutlinedButton.icon(onPressed: () => _goalDialog(context, data), icon: const Icon(Icons.add), label: const Text('Create a goal')),
    ]));
  }
}

Future<void> _goalDialog(BuildContext context, AppData data) async {
  final name = TextEditingController(); final target = TextEditingController();
  final result = await showDialog<SavingsGoal>(context: context, builder: (dialogContext) => AlertDialog(title: const Text('Create savings goal'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: name, decoration: const InputDecoration(labelText: 'Goal name')), const SizedBox(height: 10), TextField(controller: target, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Target amount', prefixText: '₱ '))]), actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')), FilledButton(onPressed: () { final value = double.tryParse(target.text); if (name.text.trim().isEmpty || value == null || value <= 0) return; Navigator.pop(dialogContext, SavingsGoal(name: name.text.trim(), target: value)); }, child: const Text('Create'))]));
  if (result != null) await data.addGoal(result);
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.goal, required this.data}); final SavingsGoal goal; final AppData data;
  @override
  Widget build(BuildContext context) {
    final progress = (goal.saved / goal.target).clamp(0.0, 1.0);
    return Card(margin: const EdgeInsets.only(bottom: 10), child: Padding(padding: const EdgeInsets.all(15), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: appGreen.withOpacity(.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.flag_outlined, color: appGreen)), const SizedBox(width: 10), Expanded(child: Text(goal.name, style: const TextStyle(fontWeight: FontWeight.bold, color: appNavy))), Text('${(progress * 100).round()}%', style: const TextStyle(color: appGreen, fontWeight: FontWeight.bold))]),
      const SizedBox(height: 14), ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: progress, minHeight: 8, color: appGreen, backgroundColor: const Color(0xFFE6EAE3))), const SizedBox(height: 8),
      Text('₱${goal.saved.toStringAsFixed(2)} of ₱${goal.target.toStringAsFixed(2)}', style: const TextStyle(color: Colors.black54)),
      Row(mainAxisAlignment: MainAxisAlignment.end, children: [TextButton(onPressed: () => _deposit(context, data, goal), child: const Text('Add savings')), IconButton(tooltip: 'Delete goal', onPressed: () => confirmDelete(context, () => data.removeGoal(goal.id)), icon: const Icon(Icons.delete_outline))]),
    ])));
  }
}

Future<void> _deposit(BuildContext context, AppData data, SavingsGoal goal) async {
  final amountController = TextEditingController();
  final amount = await showDialog<double>(context: context, builder: (dialogContext) => AlertDialog(title: Text('Add to ${goal.name}'), content: TextField(controller: amountController, autofocus: true, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', prefixText: '₱ ')), actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')), FilledButton(onPressed: () { final value = double.tryParse(amountController.text); if (value != null && value > 0) Navigator.pop(dialogContext, value); }, child: const Text('Add'))]));
  if (amount != null) { goal.saved += amount; await data.save(); }
}

class MorePage extends StatelessWidget {
  const MorePage({super.key, required this.data, required this.onLogout}); final AppData data; final VoidCallback onLogout;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(16, 14, 16, 24), children: [
    const Text('More', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: appNavy)), const SizedBox(height: 14),
    Card(child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFFE4ECE3), child: Text(data.name.isEmpty ? '?' : data.name[0].toUpperCase(), style: const TextStyle(color: appGreen, fontWeight: FontWeight.bold))), title: Text(data.name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(data.studentId.isEmpty ? 'Add your student ID' : 'Student ID: ${data.studentId}'), trailing: const Icon(Icons.chevron_right), onTap: () => _push(context, ProfilePage(data: data)))),
    const SizedBox(height: 10),
    _MenuCard(icon: Icons.receipt_long, title: 'Bills', subtitle: '${data.bills.length} recorded', onTap: () => _push(context, RecordsPage(data: data, type: 'Bills'))),
    _MenuCard(icon: Icons.autorenew_rounded, title: 'Subscriptions', subtitle: '${data.subscriptions.length} recorded', onTap: () => _push(context, RecordsPage(data: data, type: 'Subscriptions'))),
    Card(child: SwitchListTile(secondary: const Icon(Icons.notifications_outlined, color: appGreen), title: const Text('Notifications'), subtitle: const Text('Toggle reminder preference'), value: data.notifications, onChanged: (value) async { data.notifications = value; await data.save(); })),
    _MenuCard(icon: Icons.person_outline, title: 'Edit profile', onTap: () => _push(context, ProfilePage(data: data))),
    _MenuCard(icon: Icons.info_outline, title: 'About this app', onTap: () => showAboutDialog(context: context, applicationName: 'Student Allowance', applicationVersion: '1.2.0', applicationLegalese: 'Local demo app')),
    _MenuCard(icon: Icons.logout, title: 'Log out', onTap: onLogout),
  ]);
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.icon, required this.title, required this.onTap, this.subtitle}); final IconData icon; final String title; final String? subtitle; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 8), child: ListTile(leading: Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: appGreen.withOpacity(.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: appGreen, size: 21)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: subtitle == null ? null : Text(subtitle!), trailing: const Icon(Icons.chevron_right), onTap: onTap));
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.data}); final AppData data;
  @override State<ProfilePage> createState() => _ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  late final _name = TextEditingController(text: widget.data.name);
  late final _studentId = TextEditingController(text: widget.data.studentId);
  late final _allowance = TextEditingController(text: widget.data.allowance.toStringAsFixed(0));
  @override void dispose() { _name.dispose(); _studentId.dispose(); _allowance.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Profile & settings')), body: ListView(padding: const EdgeInsets.all(18), children: [
    Container(height: 104, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF719779), appGreen]), borderRadius: BorderRadius.circular(22), boxShadow: const [BoxShadow(color: Color(0x26426B55), blurRadius: 16, offset: Offset(0, 7))]), child: Center(child: CircleAvatar(radius: 32, backgroundColor: Colors.white24, child: Text(_name.text.isEmpty ? '?' : _name.text[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold))))),
    const SizedBox(height: 20), const Text('Personal information', style: TextStyle(fontWeight: FontWeight.w800, color: appNavy, fontSize: 17)), const SizedBox(height: 10),
    TextField(controller: _name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person_outline))), const SizedBox(height: 12),
    TextField(controller: _studentId, decoration: const InputDecoration(labelText: 'Student ID', prefixIcon: Icon(Icons.school_outlined))), const SizedBox(height: 12),
    TextField(controller: _allowance, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Monthly allowance', prefixText: '₱ ', prefixIcon: Icon(Icons.payments_outlined))), const SizedBox(height: 20),
    FilledButton.icon(onPressed: _save, icon: const Icon(Icons.check), label: const Text('Save changes')),
    const SizedBox(height: 13), const Card(child: ListTile(leading: Icon(Icons.lock_outline, color: appGreen), title: Text('Account security'), subtitle: Text('This demo account is stored locally on this device.'))),
  ]));
  Future<void> _save() async {
    final allowance = double.tryParse(_allowance.text);
    if (_name.text.trim().isEmpty || allowance == null || allowance < 0) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter your name and a valid allowance amount.'))); return; }
    widget.data.name = _name.text.trim(); widget.data.studentId = _studentId.text.trim(); widget.data.allowance = allowance;
    await AuthService().updateProfile(name: widget.data.name, studentId: widget.data.studentId);
    await widget.data.save();
    if (mounted) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved'))); Navigator.pop(context); }
  }
}
