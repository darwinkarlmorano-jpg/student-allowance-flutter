import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/allowance_record.dart';
import '../models/savings_goal.dart';

class AppData extends ChangeNotifier {
  final expenses = <AllowanceRecord>[];
  final bills = <AllowanceRecord>[];
  final subscriptions = <AllowanceRecord>[];
  final goals = <SavingsGoal>[];
  String name = 'Student';
  String studentId = '';
  double allowance = 5000;
  bool notifications = true;

  double get spent => expenses.fold(0, (sum, item) => sum + item.amount);
  double get balance => allowance - spent;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    List<T> decode<T>(String key, T Function(Map<String, dynamic>) fromJson) {
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return <T>[];
      try {
        return (jsonDecode(raw) as List).map((item) => fromJson(Map<String, dynamic>.from(item as Map))).toList();
      } catch (_) {
        return <T>[];
      }
    }

    expenses.addAll(decode('expenses', AllowanceRecord.fromJson));
    bills.addAll(decode('bills', AllowanceRecord.fromJson));
    subscriptions.addAll(decode('subscriptions', AllowanceRecord.fromJson));
    goals.addAll(decode('goals', SavingsGoal.fromJson));
    name = prefs.getString('profileName') ?? name;
    studentId = prefs.getString('profileStudentId') ?? studentId;
    allowance = prefs.getDouble('profileAllowance') ?? allowance;
    notifications = prefs.getBool('notifications') ?? true;
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('expenses', jsonEncode(expenses.map((item) => item.toJson()).toList()));
    await prefs.setString('bills', jsonEncode(bills.map((item) => item.toJson()).toList()));
    await prefs.setString('subscriptions', jsonEncode(subscriptions.map((item) => item.toJson()).toList()));
    await prefs.setString('goals', jsonEncode(goals.map((item) => item.toJson()).toList()));
    await prefs.setString('profileName', name);
    await prefs.setString('profileStudentId', studentId);
    await prefs.setDouble('profileAllowance', allowance);
    await prefs.setBool('notifications', notifications);
    notifyListeners();
  }

  Future<void> addRecord(List<AllowanceRecord> list, AllowanceRecord item) async { list.insert(0, item); await save(); }
  Future<void> removeRecord(List<AllowanceRecord> list, String id) async { list.removeWhere((item) => item.id == id); await save(); }
  Future<void> addGoal(SavingsGoal goal) async { goals.add(goal); await save(); }
  Future<void> removeGoal(String id) async { goals.removeWhere((goal) => goal.id == id); await save(); }
}
