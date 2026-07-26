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
import '../bloc/theme_bloc.dart';

/// The settings sections the app exposes.
enum SettingsSection { profile, account, notifications }

extension _SectionMeta on SettingsSection {
  String get label => switch (this) {
        SettingsSection.profile => 'Profile',
        SettingsSection.account => 'Account',
        SettingsSection.notifications => 'Notifications',
      };

  String get subtitle => switch (this) {
        SettingsSection.profile =>
          'Update your personal information and how others see you.',
        SettingsSection.account =>
          'Manage your account preferences and appearance.',
        SettingsSection.notifications =>
          'Choose what you want to be notified about.',
      };
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  SettingsSection _selected = SettingsSection.profile;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final profile = state.profile;
        if (state.status != ProfileStatus.success || profile == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.section),
              // Keep the panel at least as tall as the viewport so switching
              // between sections of different heights doesn't collapse the
              // layout and make it jump.
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - AppSpacing.section * 2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Header(section: _selected),
                    const SizedBox(height: AppSpacing.xxl),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 200,
                          child: _SettingsNav(
                            selected: _selected,
                            onSelect: (section) =>
                                setState(() => _selected = section),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.section),
                        Expanded(
                          child: _SectionContent(
                            section: _selected,
                            profile: profile,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.section});

  final SettingsSection section;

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
                section.label,
                style: AppTypography.headingLg.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                section.subtitle,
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
  const _SettingsNav({required this.selected, required this.onSelect});

  final SettingsSection selected;
  final ValueChanged<SettingsSection> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final section in SettingsSection.values)
          _NavTile(
            label: section.label,
            selected: section == selected,
            onTap: () => onSelect(section),
          ),
      ],
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
      child: Material(
        color: selected ? colors.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          hoverColor: colors.bgInput,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md + 2,
              horizontal: AppSpacing.xl - 2,
            ),
            child: Text(
              label,
              style: AppTypography.body.copyWith(
                color: selected ? colors.accent : colors.textSecondary,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionContent extends StatelessWidget {
  const _SectionContent({required this.section, required this.profile});

  final SettingsSection section;
  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    return switch (section) {
      SettingsSection.profile => _ProfileForm(profile: profile),
      SettingsSection.account => const _AccountSection(),
      SettingsSection.notifications => const _NotificationsSection(),
    };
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

class _AccountSection extends StatefulWidget {
  const _AccountSection();

  @override
  State<_AccountSection> createState() => _AccountSectionState();
}

class _AccountSectionState extends State<_AccountSection> {
  final _currentPassword = TextEditingController();
  final _newPassword = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _currentPassword.dispose();
    _newPassword.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _FormSection(
          title: 'Appearance',
          child: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return _SwitchTile(
                title: 'Dark mode',
                subtitle: 'Use the dark theme across the app.',
                value: state.isDark,
                onChanged: (isDark) =>
                    context.read<ThemeBloc>().add(DarkModeToggled(isDark)),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _FormSection(
          title: 'Password',
          child: Column(
            children: [
              AppInputField(
                label: 'Current password',
                icon: Icons.lock_outline,
                obscureText: true,
                controller: _currentPassword,
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppInputField(
                      label: 'New password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                      controller: _newPassword,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  Expanded(
                    child: AppInputField(
                      label: 'Confirm new password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                      controller: _confirmPassword,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NotificationsSection extends StatefulWidget {
  const _NotificationsSection();

  @override
  State<_NotificationsSection> createState() => _NotificationsSectionState();
}

class _NotificationsSectionState extends State<_NotificationsSection> {
  final _preferences = <String, bool>{
    'email': true,
    'push': true,
    'reminders': true,
    'weekly': false,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return _FormSection(
      title: 'Notifications',
      child: Column(
        children: [
          _SwitchTile(
            title: 'Email notifications',
            subtitle: 'Receive account and task updates by email.',
            value: _preferences['email']!,
            onChanged: (v) => setState(() => _preferences['email'] = v),
          ),
          Divider(height: AppSpacing.section, color: colors.borderSubtle),
          _SwitchTile(
            title: 'Push notifications',
            subtitle: 'Get real-time alerts on this device.',
            value: _preferences['push']!,
            onChanged: (v) => setState(() => _preferences['push'] = v),
          ),
          Divider(height: AppSpacing.section, color: colors.borderSubtle),
          _SwitchTile(
            title: 'Task reminders',
            subtitle: 'Be reminded before a task is due.',
            value: _preferences['reminders']!,
            onChanged: (v) => setState(() => _preferences['reminders'] = v),
          ),
          Divider(height: AppSpacing.section, color: colors.borderSubtle),
          _SwitchTile(
            title: 'Weekly summary',
            subtitle: 'A digest of your progress every Monday.',
            value: _preferences['weekly']!,
            onChanged: (v) => setState(() => _preferences['weekly'] = v),
          ),
        ],
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.body.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                subtitle,
                style: AppTypography.caption.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xl),
        Switch(value: value, onChanged: onChanged),
      ],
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
