import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/app_input_field.dart';
import '../../../../shared/widgets/ghost_button.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/surface_card.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final profile = state.profile;
        if (state.status != ProfileStatus.success || profile == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 200, child: _SettingsNav()),
                  const SizedBox(width: AppSpacing.section),
                  Expanded(child: _ProfileForm(profile: profile)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile',
                style: AppTypography.headingLg.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Update your personal information and how others see you.',
                style: AppTypography.body.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        GhostButton(label: 'Cancel', onPressed: () {}),
        const SizedBox(width: AppSpacing.lg),
        PrimaryButton(label: 'Save changes', onPressed: () {}),
      ],
    );
  }
}

class _SettingsNav extends StatelessWidget {
  const _SettingsNav();

  static const _items = [
    'Profile',
    'Account',
    'Notifications',
    'Appearance',
    'Security',
    'Billing',
    'Team',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in _items)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
            child: Material(
              color: item == 'Profile' ? colors.accentSoft : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(AppRadius.md),
                hoverColor: colors.bgInput,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.md + 2,
                    horizontal: AppSpacing.xl - 2,
                  ),
                  child: Text(
                    item,
                    style: AppTypography.body.copyWith(
                      color: item == 'Profile'
                          ? colors.accent
                          : colors.textSecondary,
                      fontWeight:
                          item == 'Profile' ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ProfileForm extends StatefulWidget {
  const _ProfileForm({required this.profile});

  final UserProfile profile;

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _controllers = {
      'first': TextEditingController(text: p.firstName),
      'last': TextEditingController(text: p.lastName),
      'email': TextEditingController(text: p.email),
      'phone': TextEditingController(text: p.phone),
      'bio': TextEditingController(text: p.bio),
      'role': TextEditingController(text: p.role),
      'company': TextEditingController(text: p.company),
      'timezone': TextEditingController(text: p.timezone),
      'language': TextEditingController(text: p.language),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ProfileHeaderCard(profile: widget.profile),
        const SizedBox(height: AppSpacing.xl),
        _FormSection(
          title: 'Personal information',
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppInputField(
                      label: 'First name',
                      controller: _controllers['first'],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  Expanded(
                    child: AppInputField(
                      label: 'Last name',
                      controller: _controllers['last'],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppInputField(
                      label: 'Email address',
                      icon: Icons.mail_outline,
                      controller: _controllers['email'],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  Expanded(
                    child: AppInputField(
                      label: 'Phone',
                      icon: Icons.phone_outlined,
                      controller: _controllers['phone'],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              AppInputField(label: 'Bio', controller: _controllers['bio']),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _FormSection(
          title: 'Work',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppInputField(
                  label: 'Role',
                  controller: _controllers['role'],
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                child: AppInputField(
                  label: 'Company',
                  controller: _controllers['company'],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _FormSection(
          title: 'Preferences',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppInputField(
                  label: 'Timezone',
                  icon: Icons.public,
                  controller: _controllers['timezone'],
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                child: AppInputField(
                  label: 'Language',
                  icon: Icons.translate,
                  controller: _controllers['language'],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SurfaceCard(
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
            ),
            child: Text(
              profile.initials,
              style: AppTypography.headingMd.copyWith(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.firstName} ${profile.lastName}',
                  style: AppTypography.headingMd.copyWith(
                    color: colors.textPrimary,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  '${profile.role} · ${profile.company}',
                  style: AppTypography.body.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          GhostButton(label: 'Upload new', onPressed: () {}),
          const SizedBox(width: AppSpacing.md),
          TextButton(
            onPressed: () {},
            child: Text(
              'Remove',
              style: AppTypography.body.copyWith(color: colors.danger),
            ),
          ),
        ],
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.headingMd.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: AppSpacing.xl),
          child,
        ],
      ),
    );
  }
}
