import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtl = TextEditingController();
  final _passwordCtl = TextEditingController();
  bool _loading = false;
  String? _error;

  void _submit() async {
    setState(() {
      _error = null;
      _loading = true;
    });
    final userProv = context.read<UserProvider>();
    final message = await userProv.login(
      email: _emailCtl.text.trim(),
      password: _passwordCtl.text,
    );
    setState(() {
      _loading = false;
    });
    if (message != null) {
      setState(() => _error = message);
    } else {
      Navigator.of(context).pushReplacementNamed('/');
    }
  }

  @override
  void dispose() {
    _emailCtl.dispose();
    _passwordCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
            TextField(
              controller: _emailCtl,
              decoration: const InputDecoration(labelText: 'الإيميل'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: _passwordCtl,
              decoration: const InputDecoration(labelText: 'كلمة المرور'),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const CircularProgressIndicator(strokeWidth: 2)
                  : const Text('دخول'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pushReplacementNamed('/register'),
              child: const Text('مفكرتش تسجل؟ سجل جديد'),
            ),
          ],
        ),
      ),
    );
  }
}
