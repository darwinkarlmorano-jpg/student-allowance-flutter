import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../services/app_data.dart';
import '../services/auth_service.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.data});
  final AppData data;
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _studentId = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _auth = AuthService();
  bool _hide = true;
  bool _busy = false;
  String? _error;
  @override void dispose() { _name.dispose(); _studentId.dispose(); _email.dispose(); _password.dispose(); _confirm.dispose(); super.dispose(); }

  Future<void> _createAccount() async {
    final email = _email.text.trim();
    if (_name.text.trim().isEmpty || _studentId.text.trim().isEmpty || email.isEmpty || _password.text.length < 6) {
      setState(() => _error = 'Fill in all fields. Password must be at least 6 characters.'); return;
    }
    if (!email.contains('@') || !email.contains('.')) { setState(() => _error = 'Enter a valid email address.'); return; }
    if (_password.text != _confirm.text) { setState(() => _error = 'The passwords do not match.'); return; }
    setState(() { _busy = true; _error = null; });
    final error = await _auth.createAccount(name: _name.text, studentId: _studentId.text, email: email, password: _password.text);
    if (!mounted) return;
    if (error != null) { setState(() { _busy = false; _error = error; }); return; }
    widget.data.name = _name.text.trim();
    widget.data.studentId = _studentId.text.trim();
    await widget.data.save();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => MainShell(data: widget.data)), (_) => false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Create account')), body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(22, 4, 22, 24), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 440), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Container(padding: const EdgeInsets.all(19), decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6F9A78), appGreen]), borderRadius: BorderRadius.circular(22), boxShadow: const [BoxShadow(color: Color(0x24426B55), blurRadius: 18, offset: Offset(0, 8))]), child: const Row(children: [CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.school_rounded, color: Colors.white)), SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Your money journey', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)), SizedBox(height: 3), Text('Start with a few details below.', style: TextStyle(color: Colors.white70, fontSize: 13))]))])),
    const SizedBox(height: 20),
    TextField(controller: _name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.badge_outlined))),
    const SizedBox(height: 11),
    TextField(controller: _studentId, decoration: const InputDecoration(labelText: 'Student ID', prefixIcon: Icon(Icons.school_outlined))),
    const SizedBox(height: 11),
    TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email address', prefixIcon: Icon(Icons.email_outlined))),
    const SizedBox(height: 11),
    TextField(controller: _password, obscureText: _hide, decoration: InputDecoration(labelText: 'Password (6+ characters)', prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(onPressed: () => setState(() => _hide = !_hide), icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined)))),
    const SizedBox(height: 11),
    TextField(controller: _confirm, obscureText: _hide, textInputAction: TextInputAction.done, onSubmitted: (_) => _createAccount(), decoration: const InputDecoration(labelText: 'Confirm password', prefixIcon: Icon(Icons.lock_reset_outlined))),
    if (_error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 13))),
    const SizedBox(height: 18),
    FilledButton(onPressed: _busy ? null : _createAccount, child: _busy ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Create my account')),
    const SizedBox(height: 11), const Text('This demo stores account details locally on this device.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12)),
  ]))))));
}
