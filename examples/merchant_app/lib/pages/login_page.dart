import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import '../src/error_text.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userName = TextEditingController(text: 'admin');
  final TextEditingController _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _userName.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final host = TkwfScope.of(context);
    try {
      final payload = await host.guest.loginAs(
        userName: _userName.text.trim(),
        password: _password.text,
      );
      if (!mounted) return;
      if (!payload.success) {
        setState(() => _error = 'Login rejected (success=false).');
      }
      // Success emits authChanges -> TkwfAuthNotifier -> GoRouter redirect.
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = describeError(err));
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('登录')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('login-username'),
                  controller: _userName,
                  decoration: const InputDecoration(labelText: '用户名'),
                ),
                TextField(
                  key: const Key('login-password'),
                  controller: _password,
                  obscureText: true,
                  onSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(labelText: '密码'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  key: const Key('login-submit'),
                  onPressed: _busy ? null : _submit,
                  child: Text(_busy ? '登录中…' : '登录'),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    key: const Key('login-error'),
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
