import 'package:flutter/material.dart';

import 'login_page.dart';
import 'sign_up_page.dart';

/// Switches between the login and sign-up screens for unauthenticated users.
/// Both screens share the same [AuthBloc] provided higher in the tree; the
/// authenticated redirect is handled by the app-level gate.
class AuthFlow extends StatefulWidget {
  const AuthFlow({super.key, required this.onAuthenticated});

  final VoidCallback onAuthenticated;

  @override
  State<AuthFlow> createState() => _AuthFlowState();
}

class _AuthFlowState extends State<AuthFlow> {
  bool _showSignUp = false;

  @override
  Widget build(BuildContext context) {
    if (_showSignUp) {
      return SignUpPage(
        onLoggedIn: widget.onAuthenticated,
        onSignInTap: () => setState(() => _showSignUp = false),
      );
    }
    return LoginPage(
      onLoggedIn: widget.onAuthenticated,
      onSignUpTap: () => setState(() => _showSignUp = true),
    );
  }
}
