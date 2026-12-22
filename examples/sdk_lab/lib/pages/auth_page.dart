import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import '../lab/lab_host.dart';
import 'page_scaffold.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.bundle});

  final LabHostBundle bundle;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final TextEditingController _user = TextEditingController(text: 'admin');
  final TextEditingController _password = TextEditingController(text: 'pw');
  String? _error;
  String _phases = '';
  bool _busy = false;

  @override
  void dispose() {
    _user.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      _busy = true;
      _error = null;
      _phases = '';
    });
    try {
      await widget.bundle.host.guest.loginAs(
        userName: _user.text,
        password: _password.text,
      );
    } on DomainClientError catch (error) {
      setState(() => _error = '${error.code}: ${error.message}');
    } catch (error) {
      setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _secureLogin() async {
    setState(() {
      _busy = true;
      _error = null;
      _phases = '';
    });
    final phases = <String>[];
    try {
      await widget.bundle.host.guest.loginSecure(
        _user.text,
        _password.text,
        iterations: 1000,
        onProgress: (phase) {
          phases.add(phase);
          if (mounted) setState(() => _phases = phases.join(' → '));
        },
      );
    } on DomainClientError catch (error) {
      setState(() => _error = '${error.code}: ${error.message}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LabPageScaffold(
      title: 'Sign in',
      children: <Widget>[
        TextField(
          key: const Key('login-username'),
          controller: _user,
          decoration: const InputDecoration(labelText: 'User name'),
        ),
        TextField(
          key: const Key('login-password'),
          controller: _password,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Password'),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: const Key('login-submit'),
          onPressed: _busy ? null : _login,
          child: Text(_busy ? 'Signing in…' : 'Sign in'),
        ),
        TextButton(
          key: const Key('login-secure'),
          onPressed: _busy ? null : _secureLogin,
          child: const Text('Secure login (challenge/PBKDF2)'),
        ),
        if (_phases.isNotEmpty) Text(_phases, key: const Key('login-phases')),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              _error!,
              key: const Key('login-error'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }
}
