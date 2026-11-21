// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:async';
import 'dart:io';

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/database/app_database.dart';
import 'package:daily_you/database/attachment_storage.dart';
import 'package:daily_you/device_info_service.dart';
import 'package:daily_you/launch_intent.dart';
import 'package:daily_you/record_mood_widget_sync.dart';
import 'package:daily_you/main.dart';
import 'package:daily_you/pages/onboarding/onboarding_page.dart';
import 'package:daily_you/utils/auto_backup_schedule.dart';
import 'package:daily_you/utils/backup_restore_utils.dart';
import 'package:daily_you/utils/onboarding_status.dart';
import 'package:daily_you/utils/wall_clock.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:daily_you/widgets/auth_popup.dart';
import 'package:material_ui/material_ui.dart';
import 'package:daily_you/l10n/generated/app_localizations.dart';
import 'package:logging/logging.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

enum _LaunchErrorType { externalAccess, migrationFailed, appOutdated }

class LaunchPage extends StatefulWidget {
  final Widget nextPage;
  const LaunchPage({super.key, required this.nextPage});

  @override
  State<LaunchPage> createState() => _LaunchPageState();
}

class _LaunchPageState extends State<LaunchPage> {
  final Logger _logger = Logger('LaunchPage');
  bool isLoading = true;
  bool _initialized = false;
  bool _onboardingPending = false;
  _LaunchErrorType _errorType = _LaunchErrorType.externalAccess;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;

      _initializeApp();
    }
  }

  Future _initializeApp() async {
    await _storeLocalizedNotificationStrings();
    await _updateAppShortcuts();
    await _checkDatabaseConnection();
  }

  Future _updateAppShortcuts() async {
    if (!Platform.isAndroid) return;
    final QuickActions quickActions = const QuickActions();
    await quickActions.initialize((shortcutType) {
      if (shortcutType == 'action_log_today') {
        DeviceInfoService().launchIntent.value = LaunchIntent.logToday();
      } else if (shortcutType == 'action_take_photo') {
        DeviceInfoService().launchIntent.value = LaunchIntent.takePhoto();
      } else if (shortcutType == 'action_take_video') {
        DeviceInfoService().launchIntent.value = LaunchIntent.takeVideo();
      }
    });

    await quickActions.clearShortcutItems();
    if (!mounted) return;
    await quickActions.setShortcutItems(<ShortcutItem>[
      ShortcutItem(
        type: 'action_log_today',
        localizedTitle: AppLocalizations.of(context)!.dailyReminderTitle,
        icon: '@drawable/ic_shortcut_edit',
      ),
      ShortcutItem(
        type: 'action_take_photo',
        localizedTitle: AppLocalizations.of(context)!.actionTakePhoto,
        icon: '@drawable/ic_shortcut_camera_alt',
      ),
      ShortcutItem(
        type: 'action_take_video',
        localizedTitle: AppLocalizations.of(context)!.actionTakeVideo,
        icon: '@drawable/ic_shortcut_videocam',
      ),
    ]);
  }

  Future _storeLocalizedNotificationStrings() async {
    var prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    await prefs.setString(
        'dailyReminderTitle', AppLocalizations.of(context)!.dailyReminderTitle);
    if (!mounted) return;
    await prefs.setString('dailyReminderDescription',
        AppLocalizations.of(context)!.dailyReminderDescription);
    if (!mounted) return;
    await prefs.setString('onThisDayNotificationTitle',
        AppLocalizations.of(context)!.flashbackOnThisDay);
    if (!mounted) return;
    await prefs.setString('onThisDayNotificationDescription',
        AppLocalizations.of(context)!.settingsOnThisDayDescription);
    if (!mounted) return;
    await prefs.setString('autoBackupFailedTitle',
        AppLocalizations.of(context)!.autoBackupFailedTitle);
    if (!mounted) return;
    await prefs.setString('backupCancelActionLabel',
        MaterialLocalizations.of(context).cancelButtonLabel);
    if (!mounted) return;
    await prefs.setString('creatingBackupStatusTemplate',
        AppLocalizations.of(context)!.creatingBackupStatus('{percent}'));
    if (!mounted) return;
    await prefs.setString('encryptingBackupStatusTemplate',
        AppLocalizations.of(context)!.encryptingBackupStatus('{percent}'));
    if (!mounted) return;
    await prefs.setString('tranferStatusTemplate',
        AppLocalizations.of(context)!.tranferStatus('{percent}'));
  }

  Future _checkDatabaseConnection() async {
    // Prompt unlock before initializing database
    if (ConfigProvider.instance.get(Settings.requirePassword)) {
      if (!mounted) return;
      await showAppDialog(
          context: context,
          builder: (context) => AuthPopup(
                mode: AuthPopupMode.unlock,
                title: AppLocalizations.of(context)!.unlockAppPrompt,
                showBiometrics:
                    ConfigProvider.instance.get(Settings.biometricUnlock),
                dismissable: false,
                onSuccess: (_) {},
              ));
    }
    _onboardingPending = await OnboardingStatus.isPending(
        databaseExisted: await AppDatabase.instance.hasLocalDatabase());
    //Initialize Database
    bool initialized;
    try {
      initialized = await AppDatabase.instance.init();
    } on DatabaseNewerThanAppException catch (error, stackTrace) {
      _logger.severe('Database is newer than the app', error, stackTrace);
      _errorType = _LaunchErrorType.appOutdated;
      _showError();
      return;
    } catch (error, stackTrace) {
      _logger.severe('Database initialization failed', error, stackTrace);
      initialized = false;
    }

    if (initialized) {
      unawaited(RecordMoodWidgetSync.sync());
      await _migrateImagesFromExternalStorage();
      if (AttachmentStorage.instance.usingExternalLocation()) {
        if (!await AttachmentStorage.instance.hasExternalLocationPermission()) {
          _errorType = _LaunchErrorType.externalAccess;
          _showError();
          return;
        }
        unawaited(AttachmentStorage.instance
            .syncAttachmentFolders(false)
            .catchError((Object error, StackTrace stackTrace) {
          _logger.severe(
              'Syncing the attachment folders failed', error, stackTrace);
        }).whenComplete(_deleteOrphanedAttachments));
      } else {
        unawaited(_deleteOrphanedAttachments());
      }
      unawaited(_catchUpMissedAutoBackup());
      await _nextPage();
      return;
    }

    _errorType = AppDatabase.instance.migrationFailed
        ? _LaunchErrorType.migrationFailed
        : _LaunchErrorType.externalAccess;
    _showError();
  }

  void _showError() {
    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  Future<void> _deleteOrphanedAttachments() async {
    try {
      await AttachmentStorage.instance.deleteOrphanedAttachments();
    } catch (error, stackTrace) {
      _logger.warning(
          'Deleting orphaned attachments failed', error, stackTrace);
    }
  }

  Future<void> _catchUpMissedAutoBackup() async {
    if (!Platform.isAndroid) return;
    final configProvider = ConfigProvider.instance;
    if (!configProvider.get(Settings.autoBackupEnabled)) return;

    final overdue = autoBackupIsOverdue(
      now: WallClock.now(),
      lastRun: DateTime.tryParse(configProvider.get(Settings.lastAutoBackup)),
      interval: AutoBackupInterval.fromKey(
          configProvider.get(Settings.autoBackupInterval)),
    );
    if (!overdue) return;

    await enqueueAutoBackupCatchup();
  }

  Future<void> _retryDatabaseConnection() async {
    setState(() {
      isLoading = true;
    });
    await _checkDatabaseConnection();
  }

  Future<void> _reportIssue() async {
    await launchUrl(Uri.https("github.com", "/Demizo/Daily_You/issues"),
        mode: LaunchMode.externalApplication);
  }

  Future<void> _migrateImagesFromExternalStorage() async {
    if (!await AttachmentStorage.instance.needsImageMigration()) return;
    if (!mounted) return;

    await BackupRestoreUtils.runWithLoadingStatus(context, (updateStatus) {
      return AttachmentStorage.instance.migrateImagesFromExternalStorage(
        updateStatus: (migrated, total) {
          if (!mounted) return;
          updateStatus(AppLocalizations.of(context)!
              .migratingImagesStatus(migrated, total));
        },
      );
    });
  }

  Future _forceLocalDatabase() async {
    try {
      await AppDatabase.instance.init(forceWithoutSync: true);
      unawaited(RecordMoodWidgetSync.sync());
      await _nextPage();
    } catch (error, stackTrace) {
      _logger.severe(
          'Forced local database initialization failed', error, stackTrace);
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _nextPage() async {
    final page = _onboardingPending
        ? OnboardingPage(nextPage: widget.nextPage)
        : widget.nextPage;
    await Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => page, allowSnapshotting: false));
  }

  Widget _buildErrorScaffold({
    required String title,
    required String description,
    required List<Widget> actions,
  }) {
    return Scaffold(
      extendBody: true,
      body: Center(
        child: Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: EdgeInsets.all(32.0),
                child: Text(
                  description,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Scaffold(body: SizedBox());

    final localizations = AppLocalizations.of(context)!;

    switch (_errorType) {
      case _LaunchErrorType.migrationFailed:
        return _buildErrorScaffold(
          title: localizations.databaseMigrationErrorTitle,
          description: localizations.databaseMigrationErrorDescription,
          actions: [
            TextButton(
                onPressed: _retryDatabaseConnection,
                child: Text(localizations.databaseMigrationErrorRetry)),
            TextButton(
                onPressed: _reportIssue,
                child: Text(localizations.errorReport)),
          ],
        );
      case _LaunchErrorType.appOutdated:
        return _buildErrorScaffold(
          title: localizations.databaseNewerErrorTitle,
          description: localizations.databaseNewerErrorDescription,
          actions: const [],
        );
      case _LaunchErrorType.externalAccess:
        return _buildErrorScaffold(
          title: localizations.errorExternalStorageAccessTitle,
          description: localizations.errorExternalStorageAccessDescription,
          actions: [
            TextButton(
                onPressed: _forceLocalDatabase,
                child: Text(localizations.errorExternalStorageAccessContinue)),
          ],
        );
    }
  }
}
