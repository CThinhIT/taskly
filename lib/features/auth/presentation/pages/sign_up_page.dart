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

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key, required this.onLoggedIn, this.onSignInTap});

  final VoidCallback onLoggedIn;
  final VoidCallback? onSignInTap;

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
            if (context.isDesktop) const _BrandPanel(),
            Expanded(child: _SignUpForm(onSignInTap: onSignInTap)),
          ],
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  static const _features = [
    'Free forever for personal use',
    'Unlimited projects and tasks',
    'Real-time sync across devices',
    'No credit card required',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 560,
      color: context.colors.accent,
      padding: const EdgeInsets.all(56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                child:
                    const Icon(Icons.check_rounded, size: 20, color: Colors.white),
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Start focusing on what\nactually matters.',
                style: AppTypography.headingXl.copyWith(
                  color: Colors.white,
                  fontSize: 44,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              SizedBox(
                width: 420,
                child: Text(
                  'Join 42,000+ teams shipping better work with a calmer '
                  'task manager.',
                  style: AppTypography.bodyLg.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.section),
              for (final feature in _features)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: _FeatureRow(text: feature),
                ),
            ],
          ),
          const _QuoteCard(),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 14, color: Colors.white),
        ),
        const SizedBox(width: AppSpacing.lg),
        Text(
          text,
          style: AppTypography.body.copyWith(
            color: Colors.white.withValues(alpha: 0.95),
          ),
        ),
      ],
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 448,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.xl + 2),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.format_quote, size: 22, color: Colors.white),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Taskly replaced three different apps for our team. It\'s the '
            'first tool that felt calm instead of chaotic.',
            style: AppTypography.body.copyWith(
              color: Colors.white.withValues(alpha: 0.95),
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  'MJ',
                  style: AppTypography.caption.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                'Maya Johnson · Head of Ops',
                style: AppTypography.caption.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SignUpForm extends StatefulWidget {
  const _SignUpForm({this.onSignInTap});

  final VoidCallback? onSignInTap;

  @override
  State<_SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<_SignUpForm> {
  final _firstController = TextEditingController();
  final _lastController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _agreed = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() => setState(() {}));
    _firstController.addListener(() => setState(() {}));
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _firstController.dispose();
    _lastController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _agreed &&
      _firstController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  void _submit() {
    if (!_canSubmit) return;
    context.read<AuthBloc>().add(
          SignUpSubmitted(
            firstName: _firstController.text.trim(),
            lastName: _lastController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.bgCanvas,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: AuthSwitchLink(
                    prompt: 'Already have an account? ',
                    action: 'Sign in',
                    onTap: widget.onSignInTap,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'Create your account',
                  style: AppTypography.headingXl.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Set up your workspace in less than 2 minutes.',
                  style: AppTypography.body.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Row(
                  children: const [
                    Expanded(
                      child: _SocialButton(label: 'Google', icon: Icons.g_mobiledata),
                    ),
                    SizedBox(width: AppSpacing.md),
                    Expanded(child: _SocialButton(label: 'Apple', icon: Icons.apple)),
                    SizedBox(width: AppSpacing.md),
                    Expanded(child: _SocialButton(label: 'GitHub', icon: Icons.code)),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                const _OrDivider(),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppInputField(
                        label: 'First name',
                        hint: 'Alex',
                        controller: _firstController,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: AppInputField(
                        label: 'Last name',
                        hint: 'Morgan',
                        controller: _lastController,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                AppInputField(
                  label: 'Work email',
                  hint: 'you@company.com',
                  icon: Icons.mail_outline,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppInputField(
                  label: 'Password',
                  hint: 'Create a strong password',
                  icon: Icons.lock_outline,
                  controller: _passwordController,
                  obscureText: true,
                ),
                const SizedBox(height: AppSpacing.md),
                _PasswordStrength(password: _passwordController.text),
                const SizedBox(height: AppSpacing.xl),
                _TermsRow(
                  value: _agreed,
                  onChanged: (v) => setState(() => _agreed = v),
                ),
                const SizedBox(height: AppSpacing.xl),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final loading = state.status == AuthStatus.loading;
                    return PrimaryButton(
                      label: loading ? 'Creating account…' : 'Create account',
                      expand: true,
                      onPressed: (loading || !_canSubmit) ? null : _submit,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.bgSurface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(AppRadius.md),
        hoverColor: colors.bgInput,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: colors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: colors.textPrimary),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  label,
                  style: AppTypography.label.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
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

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(child: Divider(color: colors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Text(
            'or',
            style: AppTypography.caption.copyWith(color: colors.textMuted),
          ),
        ),
        Expanded(child: Divider(color: colors.border)),
      ],
    );
  }
}

class _PasswordStrength extends StatelessWidget {
  const _PasswordStrength({required this.password});

  final String password;

  /// 0..3 strength score from length + character variety.
  int get _score {
    if (password.isEmpty) return 0;
    var score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'[0-9!@#\$%^&*]').hasMatch(password)) score++;
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const labels = ['Too short', 'Weak', 'Good', 'Strong'];
    final barColors = [colors.danger, colors.warning, colors.success];

    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: i < _score ? barColors[_score - 1] : colors.chartTrack,
                borderRadius: BorderRadius.circular(AppRadius.round),
              ),
            ),
          ),
        ],
        const SizedBox(width: AppSpacing.lg),
        Text(
          labels[_score],
          style: AppTypography.caption.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }
}

class _TermsRow extends StatelessWidget {
  const _TermsRow({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => onChanged(!value),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: value ? colors.accent : colors.bgInput,
              borderRadius: BorderRadius.circular(AppRadius.xs),
              border: Border.all(
                color: value ? colors.accent : colors.border,
                width: 1.5,
              ),
            ),
            child: value
                ? const Icon(Icons.check, size: 13, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: RichText(
              text: TextSpan(
                style: AppTypography.caption.copyWith(
                  color: colors.textSecondary,
                  height: 1.4,
                ),
                children: [
                  const TextSpan(text: 'I agree to the '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(color: colors.accent),
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(color: colors.accent),
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
