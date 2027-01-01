// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:daily_you/plugins/installed_plugin.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showFailureDialog(BuildContext context,
    {required String description, Object? error}) {
  return showAppDialog(
    context: context,
    builder: (context) => FailureDialog(
        description: description,
        details: error?.toString(),
        // The app's developers can't fix somebody else's plugin
        canReport: error is! PluginException),
  );
}

class FailureDialog extends StatelessWidget {
  const FailureDialog(
      {super.key,
      required this.description,
      this.details,
      this.canReport = true});

  final String description;
  final String? details;
  final bool canReport;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(AppLocalizations.of(context)!.errorTitle),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            if (details != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 200),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: SingleChildScrollView(
                        child: SelectableText(details!),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Clipboard.setData(ClipboardData(text: details ?? description)),
          child: Text(MaterialLocalizations.of(context).copyButtonLabel),
        ),
        if (canReport)
          TextButton(
            onPressed: () => launchUrl(
                Uri.https("github.com", "/Demizo/Daily_You/issues"),
                mode: LaunchMode.externalApplication),
            child: Text(AppLocalizations.of(context)!.errorReport),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}
