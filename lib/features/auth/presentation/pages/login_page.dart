import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/app_input_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_switch_link.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.onLoggedIn, this.onSignUpTap});

  /// Called once authentication succeeds.
  final VoidCallback onLoggedIn;

  /// Called when the user chooses to switch to the sign-up screen.
  final VoidCallback? onSignUpTap;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) onLoggedIn();
      },
      child: Scaffold(
        body: Row(
          children: [
            if (context.isDesktop)
              const Expanded(child: _BrandPanel()),
            Expanded(child: _LoginForm(onSignUpTap: onSignUpTap)),
          ],
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.accent,
      child: Padding(
        padding: const EdgeInsets.all(56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Text(
                  'Taskly',
                  style: AppTypography.headingMd.copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              'Organize your day,\nachieve more.',
              style: AppTypography.headingXl.copyWith(
                color: Colors.white,
                fontSize: 40,
                height: 1.15,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: 420,
              child: Text(
                'Tasker helps you plan, track and complete your tasks with '
                'clarity. Stay in flow with elegant focus and visual progress.',
                style: AppTypography.bodyLg.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                  height: 1.5,
                ),
              ),
            ),
            const Spacer(),
            const _MiniProgressCard(),
          ],
        ),
      ),
    );
  }
}

class _MiniProgressCard extends StatelessWidget {
  const _MiniProgressCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s progress',
                style: AppTypography.label.copyWith(color: Colors.white),
              ),
              Text(
                '68%',
                style: AppTypography.label.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.round),
            child: LinearProgressIndicator(
              value: 0.68,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm({this.onSignUpTap});

  final VoidCallback? onSignUpTap;

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _emailController = TextEditingController(text: 'alex@fastboy.net');
  final _passwordController = TextEditingController(text: 'password');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AuthBloc>().add(
          LoginSubmitted(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.bgSurface,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back',
                  style: AppTypography.headingXl.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Sign in to continue managing your tasks.',
                  style: AppTypography.body.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.section),
                AppInputField(
                  label: 'Email address',
                  hint: 'you@example.com',
                  icon: Icons.mail_outline,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppInputField(
                  label: 'Password',
                  hint: 'Enter your password',
                  icon: Icons.lock_outline,
                  controller: _passwordController,
                  obscureText: true,
                ),
                const SizedBox(height: AppSpacing.lg),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state.status != AuthStatus.failure ||
                        state.error == null) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(
                        state.error!,
                        style: AppTypography.caption.copyWith(
                          color: colors.danger,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final loading = state.status == AuthStatus.loading;
                    return PrimaryButton(
                      label: loading ? 'Signing in…' : 'Continue',
                      expand: true,
                      onPressed: loading ? null : _submit,
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                Center(
                  child: AuthSwitchLink(
                    prompt: 'Don\'t have an account? ',
                    action: 'Sign up',
                    onTap: widget.onSignUpTap,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
