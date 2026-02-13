import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/hover_button.dart';

class LoginFormPage extends StatefulWidget {
  final String? roleHint;

  const LoginFormPage({super.key, this.roleHint});

  @override
  State<LoginFormPage> createState() => _LoginFormPageState();
}

class _LoginFormPageState extends State<LoginFormPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _auth = AuthService();
  final _users = UserService();

  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final user = await _auth.signIn(
        email: _email.text.trim(),
        password: _password.text,
      );

      if (user != null && context.mounted) {
        Navigator.pushReplacementNamed(context, '/role');
      }
    } catch (e) {
      setState(() => _error = e.toString());
    }

    setState(() => _loading = false);
  }

  Future<void> _signup() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final user = await _auth.signUp(
        email: _email.text.trim(),
        password: _password.text,
      );

      if (user != null) {
        await _users.createUserProfile(
          uid: user.uid,
          email: user.email ?? '',
          role: widget.roleHint ?? 'student',
        );

        if (context.mounted) {
          Navigator.pushReplacementNamed(context, '/role');
        }
      }
    } catch (e) {
      setState(() => _error = e.toString());
    }

    setState(() => _loading = false);
  }


  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      backgroundColor: Color(0xFFE0F7FA),
      showBackButton: true,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.roleHint != null
                      ? "Login as ${widget.roleHint}"
                      : "Login",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: "Email"),
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password"),
                ),

                const SizedBox(height: 16),

                if (_error != null)
                  Text(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                  ),

                const SizedBox(height: 16),

                if (_loading)
                  const CircularProgressIndicator()
                else
                  Row(
                    children: [
                      Expanded(
                        child: HoverButton(
                          onTap: _login,
                          label:"Login",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: HoverButton(
                          onTap: _signup,
                          label: "Sign Up",
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
