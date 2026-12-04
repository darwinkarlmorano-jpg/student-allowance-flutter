import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../services/app_data.dart';
import '../services/auth_service.dart';
import 'main_shell.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.data});
  final AppData data;
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identity = TextEditingController();
  final _password = TextEditingController();
  final _auth = AuthService();
  bool _hidePassword = true;
  bool _busy = false;
  String? _error;
  @override void dispose() { _identity.dispose(); _password.dispose(); super.dispose(); }

  Future<void> _login() async {
    if (_identity.text.trim().isEmpty || _password.text.isEmpty) { setState(() => _error = 'Enter your email/student ID and password.'); return; }
    setState(() { _busy = true; _error = null; });
    final error = await _auth.signIn(identity: _identity.text, password: _password.text);
    if (!mounted) return;
    if (error != null) { setState(() { _busy = false; _error = error; }); return; }
    final profile = await _auth.accountProfile();
    widget.data.name = profile['name'] ?? 'Student';
    widget.data.studentId = profile['studentId'] ?? '';
    await widget.data.save();
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainShell(data: widget.data)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(22), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 440), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Center(child: SizedBox(width: 118, height: 112, child: Stack(alignment: Alignment.center, children: [
      Positioned(top: 14, child: Container(width: 88, height: 82, decoration: BoxDecoration(color: const Color(0xFFE0E9DC), borderRadius: BorderRadius.circular(26), boxShadow: const [BoxShadow(color: Color(0x1D26352E), blurRadius: 0, offset: Offset(0, 7))]))),
      Container(width: 88, height: 82, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6F9A78), appGreen]), borderRadius: BorderRadius.circular(26), boxShadow: const [BoxShadow(color: Color(0x28426B55), blurRadius: 17, offset: Offset(0, 8))]), child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 39)),
    ]))),
    const SizedBox(height: 20), const Text('Welcome back', textAlign: TextAlign.center, style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900, color: appNavy)),
    const SizedBox(height: 6), const Text('Your allowance, neatly in hand.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 26),
    TextField(controller: _identity, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next, decoration: const InputDecoration(labelText: 'Email or student ID', prefixIcon: Icon(Icons.person_outline))),
    const SizedBox(height: 13),
    TextField(controller: _password, obscureText: _hidePassword, onSubmitted: (_) => _login(), decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(onPressed: () => setState(() => _hidePassword = !_hidePassword), icon: Icon(_hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined)))),
    if (_error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 13))),
    const SizedBox(height: 18),
    FilledButton(onPressed: _busy ? null : _login, child: _busy ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Log in')),
    const SizedBox(height: 16),
    Row(children: const [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('NEW HERE?', style: TextStyle(color: Colors.black45, fontSize: 11, letterSpacing: 1, fontWeight: FontWeight.bold))), Expanded(child: Divider())]),
    const SizedBox(height: 12),
    OutlinedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(data: widget.data))), icon: const Icon(Icons.person_add_alt_1), label: const Text('Create an account'), style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50), foregroundColor: appGreen, side: const BorderSide(color: appGreen), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)))),
    const SizedBox(height: 14), const Text('Your account is saved on this device.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12)),
  ]))))));
}
