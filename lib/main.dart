import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screens/login_screen.dart';
import 'services/app_data.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final data = AppData();
  await data.load();
  runApp(StudentAllowanceApp(data: data));
}

class StudentAllowanceApp extends StatelessWidget {
  const StudentAllowanceApp({super.key, required this.data});
  final AppData data;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Student Allowance',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: LoginScreen(data: data),
      );
}
