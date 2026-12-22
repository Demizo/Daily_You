// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/pages/onboarding/onboarding_illustrations.dart';
import 'package:daily_you/pages/onboarding/onboarding_scope.dart';
import 'package:daily_you/pages/onboarding/onboarding_step_layout.dart';
import 'package:daily_you/providers/mood_scale_provider.dart';
import 'package:daily_you/widgets/mood_scale_setting.dart';
import 'package:daily_you/widgets/theme_mode_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final levels = context.watch<MoodScaleProvider>().levels;

    return OnboardingStepLayout(
      index: index,
      illustration: WelcomeIllustration(
          ambient: OnboardingScope.of(context).ambient, levels: levels),
      title: l10n.onboardingWelcomeTitle,
      description: l10n.onboardingWelcomeDescription,
      children: [
        ThemeModePicker(restingColor: theme.colorScheme.surfaceContainerHigh),
        const SizedBox(height: 20),
        Card.filled(
          margin: EdgeInsets.zero,
          color: theme.colorScheme.surfaceContainerHigh,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => MoodScaleSetting.edit(context,
                title: l10n.onboardingMoodsCustomize),
            child: Column(
              children: [
                const IgnorePointer(child: MoodScaleSetting()),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8,
                    children: [
                      Icon(Icons.edit_rounded,
                          size: 18, color: theme.colorScheme.primary),
                      Text(
                        l10n.onboardingMoodsCustomize,
                        style: theme.textTheme.titleSmall
                            ?.copyWith(color: theme.colorScheme.primary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
