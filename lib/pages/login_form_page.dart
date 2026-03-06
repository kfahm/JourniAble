import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/hover_button.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class LoginFormPage extends StatefulWidget {
  final String? roleHint;

  const LoginFormPage({super.key, this.roleHint});

  @override
  State<LoginFormPage> createState() => _LoginFormPageState( );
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
      // backgroundColor: Color(0xFFE0F7FA),
      showBackButton: true,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: 
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  /// TITLE CARD
                  GlassCard(
                    child: Text(
                      widget.roleHint != null
                          ? "Login as ${widget.roleHint}"
                          : "Login",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// EMAIL CARD
                  GlassCard(
                    child: TextField(
                      controller: _email,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// PASSWORD CARD
                  GlassCard(
                    child: TextField(
                      controller: _password,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// ERROR CARD (only if exists)
                  if (_error != null)
                    GlassCard(
                      child: Text(
                        _error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),

                  const SizedBox(height: 16),

                  /// BUTTON CARD
                  if (_loading)
                    const CircularProgressIndicator()
                  else
                    GlassCard(
                      padding: const EdgeInsets.all(12),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final double buttonHeight = 48;
                          final double buttonWidth =
                              (constraints.maxWidth - 12) / 2;

                          return Row(
                            children: [
                              HoverButton(
                                onTap: _login,
                                label: "Login",
                                width: buttonWidth,
                                height: buttonHeight,
                              ),
                              const SizedBox(width: 12),
                              HoverButton(
                                onTap: _signup,
                                label: "Sign Up",
                                color: const Color(0xFF449EAE),
                                width: buttonWidth,
                                height: buttonHeight,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                ],
              )
          )
        )
      )
    );
  }
}
