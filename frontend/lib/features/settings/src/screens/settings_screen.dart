import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hexbase_tally/core/config/app_config.dart';
import 'package:hexbase_tally/core/config/app_strings.dart';
import 'package:hexbase_tally/core/theme/app_theme.dart';
import 'package:hexbase_tally/core/theme/theme_provider.dart';

/// Skeleton settings screen for appearance, company profile, and system info.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final semantic = theme.extension<AppSemanticColors>();
    final border = semantic?.border ?? (isDark ? kDarkBorder : kLightBorder);
    final textMuted = semantic?.textMuted ?? (isDark ? kDarkTextMuted : kLightTextMuted);
    final themeMode = ref.watch(themeModeProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.navSettings,
            style: theme.textTheme.headlineSmall ??
                TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.4,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Configure appearance, company preferences, and storage settings.',
            style: theme.textTheme.bodyMedium?.copyWith(color: textMuted) ??
                TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 13,
                  color: textMuted,
                ),
          ),
          const SizedBox(height: 20),
          _SettingsCard(
            border: border,
            title: 'Appearance',
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Dark Mode'),
                subtitle: Text(
                  'Toggle between light and dark interface themes',
                  style: TextStyle(color: textMuted, fontSize: 12),
                ),
                value: themeMode == ThemeMode.dark,
                onChanged: (_) => ref.read(themeModeProvider.notifier).toggleTheme(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsCard(
            border: border,
            title: 'Application & Storage',
            children: [
              _InfoRow(label: 'Application', value: AppStrings.appTitle, textMuted: textMuted),
              const Divider(height: 20),
              _InfoRow(label: 'Local Database', value: AppConfig.databaseName, textMuted: textMuted),
              const Divider(height: 20),
              _InfoRow(label: 'API Base URL', value: AppConfig.apiBaseUrl, textMuted: textMuted),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final Color border;
  final String title;
  final List<Widget> children;

  const _SettingsCard({
    required this.border,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(kRadius),
        border: Border.all(color: border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color textMuted;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.textMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: textMuted, fontSize: 13)),
        const SizedBox(width: 16),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
