// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'Log i dag!';

  @override
  String get dailyReminderDescription => 'Skriv din daglige log…';

  @override
  String get actionTakePhoto => 'Take photo';

  @override
  String get actionTakeVideo => 'Tag video';

  @override
  String get actionRecordAudio => 'Optag lyd';

  @override
  String get actionAddImage => 'Tilføj billede';

  @override
  String get actionAddVideo => 'Tilføj video';

  @override
  String get actionAddAudio => 'Tilføj lyd';

  @override
  String get actionToday => 'I dag';

  @override
  String get actionOtherDay => 'Anden dag';

  @override
  String get pageHomeTitle => 'Hjem';

  @override
  String get jumpToMonthTitle => 'Gå til måned';

  @override
  String get jumpToLogTitle => 'Gå til log';

  @override
  String get flashbacksTitle => 'Minder';

  @override
  String get settingsFlashbacksExcludeBadDays => 'Ekskluder dårlige dage';

  @override
  String get flaskbacksEmpty => 'Ingen minder endnu…';

  @override
  String get flashbackGoodDay => 'En god dag';

  @override
  String get flashbackRandomDay => 'En tilfældig dag';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger siden',
      one: '$count uge siden',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder siden',
      one: '$count måned siden',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år siden',
      one: '$count år siden',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'På denne dag';

  @override
  String get pageGalleryTitle => 'Galleri';

  @override
  String get searchLogsHint => 'Søg i logs…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logs',
      one: '$count log',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ord',
      one: '$count ord',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'Ingen logs…';

  @override
  String get noResults => 'Ingen resultater…';

  @override
  String get sortDateTitle => 'Dato';

  @override
  String get sortOrderAscendingTitle => 'Stigende';

  @override
  String get sortOrderDescendingTitle => 'Faldende';

  @override
  String get pageStatisticsTitle => 'Statistikker';

  @override
  String get statisticsNotEnoughData => 'Ikke nok data…';

  @override
  String get statisticsRangeOneMonth => '1 måned';

  @override
  String get statisticsRangeSixMonths => '6 måneder';

  @override
  String get statisticsRangeOneYear => '1 år';

  @override
  String get statisticsRangeAllTime => 'Altid';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag oversigt';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag efter dag';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag Over tid';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return 'Influences $tag';
  }

  @override
  String get chartGroupingLabel => 'Gruppe efter';

  @override
  String get chartGroupingDay => 'Dag';

  @override
  String get chartGroupingWeek => 'Uge';

  @override
  String get chartGroupingMonth => 'Måned';

  @override
  String get chartGroupingYear => 'År';

  @override
  String get chartSmoothingLabel => 'Smoothing';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nuværende stribe $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Længste stribe $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Great Days $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dage siden en dårlig dag $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Day Streak',
    );
    return '$_temp0';
  }

  @override
  String statsLogsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logs',
      one: 'Log',
    );
    return '$_temp0';
  }

  @override
  String statsWordsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Words',
      one: 'Word',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Days',
      one: 'Day',
    );
    return '$_temp0';
  }

  @override
  String get statsLongestStreakTitle => 'Længste Streak';

  @override
  String get statsWritingTitle => 'Skrivning';

  @override
  String get statsWordsPerLogTitle => 'Ord pr. Log';

  @override
  String get statsWordsPerDayTitle => 'Words per Day';

  @override
  String get statsLongestLogTitle => 'Længste Log';

  @override
  String statsMostActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Most Active Days',
      one: 'Most Active Day',
    );
    return '$_temp0';
  }

  @override
  String statsDaysOfRange(int written, int total) {
    final intl.NumberFormat writtenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String writtenString = writtenNumberFormat.format(written);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString Days',
      one: '$totalString Day',
    );
    return '$writtenString of $_temp0';
  }

  @override
  String get statsAverageTitle => 'Gennemsnit';

  @override
  String get statsHighestTitle => 'Højeste';

  @override
  String get statsLowestTitle => 'Laveste';

  @override
  String get statsDaysLoggedTitle => 'Dage Logget';

  @override
  String get statsOfDaysLabel => 'af dage';

  @override
  String get statsCustomizeTitle => 'Tilpas';

  @override
  String get errorExternalStorageAccessTitle => 'Kan ikke tilgå eksternt lager';

  @override
  String get errorExternalStorageAccessDescription =>
      'Hvis du bruger netværkslagring, skal du sikre, at tjenesten er online, og at du har netværksadgang.\n\nEllers kan appen have mistet tilladelser til den eksterne mappe. Gå til indstillinger og vælg den igen for at gendanne adgang.\n\nAdvarsel: Ændringer synkroniseres ikke, før adgangen til lagringsplaceringen er gendannet!';

  @override
  String get errorExternalStorageAccessContinue => 'Fortsæt med lokal database';

  @override
  String get databaseMigrationErrorTitle => 'Kunne ikke flytte dine data';

  @override
  String get databaseMigrationErrorDescription =>
      'Your entries are safe but couldn\'t be moved to the app\'s storage.\n\nTry again, and report the issue if it keeps happening.';

  @override
  String get databaseMigrationErrorRetry => 'Retry';

  @override
  String get databaseNewerErrorTitle => 'Opdatering påkrævet';

  @override
  String get databaseNewerErrorDescription =>
      'Dine data blev gemt af en nyere version af Daily You. Denne version kan ikke åbne den sikkert. Opdater app\'en for at fortsætte.';

  @override
  String get errorReport => 'Rapporter fejl';

  @override
  String get lastModified => 'Ændret';

  @override
  String get writeSomethingHint => 'Skriv noget…';

  @override
  String get titleHint => 'Titel…';

  @override
  String get deleteLogTitle => 'Slet log';

  @override
  String get deleteLogDescription => 'Vil du slette denne log?';

  @override
  String get deletePhotoTitle => 'Slet foto';

  @override
  String get deletePhotoDescription => 'Vil du slette dette foto?';

  @override
  String get deleteAttachmentTitle => 'Slet vedhæftet fil';

  @override
  String get deleteAttachmentDescription =>
      'Vil du slette denne vedhæftede fil?';

  @override
  String get largeAttachmentWarningTitle => 'Stor vedhæftet fil';

  @override
  String get largeAttachmentWarningDescription =>
      'Denne vedhæftede fil er stor og vil øge din backup størrelse.';

  @override
  String get dontShowAgain => 'Vis ikke igen';

  @override
  String get pageSettingsTitle => 'Indstillinger';

  @override
  String get settingsAppearanceTitle => 'Udseende';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get settingsPureBlack => 'Pure black dark mode';

  @override
  String get settingsFirstDayOfWeek => 'Ugens første dag';

  @override
  String get settingsCalendarSystem => 'Kalendersystem';

  @override
  String get calendarSystemGregorian => 'Gregorian';

  @override
  String get calendarSystemJalali => 'Jalali';

  @override
  String get settingsUseSystemAccentColor => 'Brug systemets accentfarve';

  @override
  String get settingsCustomAccentColor => 'Brugerdefineret accentfarve';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar => 'Vis markdown-værktøjslinje';

  @override
  String get settingsShowFlashbacks => 'Vis minder';

  @override
  String get settingsChangeMoodIcons => 'Skift humør-ikoner';

  @override
  String get moodIconPrompt => 'Angiv et ikon';

  @override
  String get moodVeryUnpleasant => 'Meget ubehageligt';

  @override
  String get moodUnpleasant => 'Ubehageligt';

  @override
  String get moodNeutral => 'Neutral';

  @override
  String get moodPleasant => 'Behagelig';

  @override
  String get moodVeryPleasant => 'Meget behageligt';

  @override
  String get settingsFlashbacksViewLayout => 'Flashbacks View Layout';

  @override
  String get settingsGalleryViewLayout => 'Gallery View Layout';

  @override
  String get settingsHideImagesInGallery => 'Skjul billeder i Galleri';

  @override
  String get settingsHideImages => 'Skjul billeder';

  @override
  String get pageCalendarTitle => 'Kalender';

  @override
  String get viewLayoutList => 'Liste';

  @override
  String get viewLayoutGrid => 'Grid';

  @override
  String get settingsNotificationsTitle => 'Meddelelser';

  @override
  String get settingsDailyReminderOnboarding =>
      'Aktivér daglige påmindelser for at forblive konsekvent!';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'Du vil blive bedt om \'scheduler alarmer\' tilladelsen for at kunne sende påmindelser på et tilfældigt tidspunkt eller på din foretrukne tid.';

  @override
  String get settingsDailyReminderTitle => 'Daglig påmindelse';

  @override
  String get settingsOnThisDayDescription => 'Besøg tidligere minder';

  @override
  String get settingsDailyReminderDescription => 'En blid påmindelse hver dag';

  @override
  String get settingsReminderTime => 'Påmindelsestid';

  @override
  String get settingsFixedReminderTimeTitle => 'Fast påmindelsestid';

  @override
  String get settingsFixedReminderTimeDescription =>
      'Vælg et fast tidspunkt for påmindelsen';

  @override
  String get settingsExactAlarmsTitle => 'Tillad nøjagtige alarmer?';

  @override
  String get settingsExactAlarmsDescription =>
      'Alarmer kan blive forsinket med flere minutter, medmindre du tillader nøjagtige alarmer.';

  @override
  String get settingsAlwaysSendReminderTitle => 'Send altid påmindelse';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'Send påmindelse, selvom en log allerede er startet';

  @override
  String get settingsCustomizeNotificationTitle => 'Tilpas meddelelser';

  @override
  String get settingsTemplatesTitle => 'Skabeloner';

  @override
  String get settingsDefaultTemplate => 'Standardskabelon';

  @override
  String get manageTemplates => 'Administrer skabeloner';

  @override
  String get addTemplate => 'Tilføj en skabelon';

  @override
  String get newTemplate => 'Ny skabelon';

  @override
  String get noTemplateTitle => 'Ingen';

  @override
  String get noTemplatesDescription => 'Ingen skabeloner oprettet endnu…';

  @override
  String get templateVariableTime => 'Time';

  @override
  String get templateDefaultTimestampTitle => 'Timestamp';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => 'Dagsoversigt';

  @override
  String get templateDefaultSummaryBody => '### Summary\n- \n\n### Quote\n> ';

  @override
  String get templateDefaultReflectionTitle => 'Refleksion';

  @override
  String get templateDefaultReflectionBody =>
      '## Hvad var det bedste ved i dag?\n- \n\n## Hvad er du taknemmelig for?\n- \n\n## Hvad ser du frem til?\n- ';

  @override
  String get settingsTagsTitle => 'Tags';

  @override
  String get manageTags => 'Administrer tags';

  @override
  String get tagTypeLabelTitle => 'Etiketter';

  @override
  String get tagTypeTrackerTitle => 'Tracker';

  @override
  String get nameHint => 'Navn';

  @override
  String get tagColorLabel => 'Farve';

  @override
  String get iconPickerTitle => 'Vælg ikon';

  @override
  String get iconPickerIconsTab => 'Ikoner';

  @override
  String get iconPickerCustomTab => 'Custom';

  @override
  String get iconPickerSearchHint => 'Søg ikoner…';

  @override
  String get colorPickerTitle => 'Vælg farve';

  @override
  String get colorPickerPaletteTab => 'Farver';

  @override
  String get iconGroupMoodPeople => 'Humør & Personer';

  @override
  String get iconGroupHealth => 'Sundhed';

  @override
  String get iconGroupWorkFinance => 'Arbejde & Finans';

  @override
  String get iconGroupHabitsGoals => 'Habits & Goals';

  @override
  String get iconGroupNature => 'Nature';

  @override
  String get iconGroupFoodDrink => 'Food & Drink';

  @override
  String get iconGroupHome => 'Home';

  @override
  String get iconGroupTravel => 'Travel';

  @override
  String get iconGroupSymbols => 'Symbols';

  @override
  String get tagCategoryLabel => 'Category';

  @override
  String get tagLabel => 'Tag';

  @override
  String get tagCategoryUncategorized => 'Uncategorized';

  @override
  String get newCategoryTitle => 'New Category';

  @override
  String get shareButtonLabel => 'Share';

  @override
  String get importErrorDescription => 'Failed to import file!';

  @override
  String get exportErrorDescription => 'Failed to export file!';

  @override
  String get deleteTitle => 'Delete';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' It is used in $count logs.',
      one: ' It is used in 1 log.',
      zero: '',
    );
    return 'Delete \"$name\"?$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Its $count tags will also be deleted.',
      one: ' Its 1 tag will also be deleted.',
      zero: '',
    );
    return 'Delete \"$name\"?$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get filterTagsTitle => 'Filter';

  @override
  String get tagFilterModeAny => 'Any Tag';

  @override
  String get tagFilterModeAll => 'All Tags';

  @override
  String get clearAllFilters => 'Clear All';

  @override
  String get noTagsFilterLabel => 'No Tags';

  @override
  String get clearFilter => 'Clear';

  @override
  String showLogsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count logs',
      one: 'Show $count log',
    );
    return '$_temp0';
  }

  @override
  String get filterPillAttachments => 'Attachments';

  @override
  String get filterPillKeywords => 'Keywords';

  @override
  String get noMoodFilterLabel => 'No Mood';

  @override
  String get noAttachmentsFilterLabel => 'No Attachments';

  @override
  String get noTextFilterLabel => 'No Text';

  @override
  String partialMatchCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partial matches',
      one: '$count partial match',
    );
    return '$_temp0';
  }

  @override
  String tagCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '$count tag',
    );
    return '$_temp0';
  }

  @override
  String dateFilterLastMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count months',
      one: 'Last month',
    );
    return '$_temp0';
  }

  @override
  String get dateFilterCustomRange => 'Custom range';

  @override
  String get keywordFilterHint => 'Add a keyword…';

  @override
  String get keywordFilterMatchAll => 'All keywords';

  @override
  String get keywordFilterMatchAny => 'Any keyword';

  @override
  String get keywordFilterMatchCase => 'Match case';

  @override
  String keywordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keywords',
      one: '$count keyword',
    );
    return '$_temp0';
  }

  @override
  String dateFilterRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get addTagsTitle => 'Add Tags';

  @override
  String get addTagsSearchHint => 'Search tags…';

  @override
  String get tagPickerSortManualLabel => 'Manual order';

  @override
  String get tagPickerSortUsageLabel => 'Sort by usage';

  @override
  String get tagFavoriteName => 'Favorite';

  @override
  String get tagEnergyName => 'Energy';

  @override
  String get tagCategoryPeopleName => 'People';

  @override
  String get tagCategoryActivitiesName => 'Activities';

  @override
  String get tagExerciseName => 'Exercise';

  @override
  String get tagSocializingName => 'Socializing';

  @override
  String get tagHobbyName => 'Hobby';

  @override
  String get tagEntertainmentName => 'Entertainment';

  @override
  String get tagDiningName => 'Dining';

  @override
  String get tagChoresName => 'Chores';

  @override
  String get tagCategoryEmotionsName => 'Emotions';

  @override
  String get tagExcitedName => 'Excited';

  @override
  String get tagGratefulName => 'Grateful';

  @override
  String get tagCalmName => 'Calm';

  @override
  String get tagTiredName => 'Tired';

  @override
  String get tagAnxiousName => 'Anxious';

  @override
  String get tagAnnoyedName => 'Annoyed';

  @override
  String get welcomeLogBodyText =>
      '## Welcome to Daily You\n\n> Every day is worth remembering, capture it!\n\n**Daily You** is free, [open source](https://github.com/Demizo/Daily_You), and community supported. Built around the belief that your diary should be yours, not a product:\n\n- No ads\n- No locked features\n- No tracking or data collection\n\nWhether you\'re journaling, reflecting, or just noting what made you smile, **Daily You** gives you a private space that\'s _truly your own_.';

  @override
  String get settingsStorageTitle => 'Lager';

  @override
  String get settingsImageQuality => 'Billedkvalitet';

  @override
  String get settingsMediaQualityTitle => 'Media Quality';

  @override
  String get imageQualityHigh => 'Høj';

  @override
  String get imageQualityMedium => 'Middel';

  @override
  String get imageQualityLow => 'Lav';

  @override
  String get imageQualityNoCompression => 'Ingen komprimering';

  @override
  String get settingsStorageUsage => 'Storage Usage';

  @override
  String get settingsLogFolder => 'Logmappe';

  @override
  String get settingsImageFolder => 'Billedmappe';

  @override
  String get settingsExternalSyncTitle => 'Sync with External Location';

  @override
  String get chooseFolderHint => 'Choose a folder';

  @override
  String get warningTitle => 'Advarsel';

  @override
  String get logFolderWarningDescription =>
      'Hvis den valgte mappe allerede indeholder en \'daily_you.db\'-fil, bruges den til at overskrive dine eksisterende logs!';

  @override
  String get errorTitle => 'Fejl';

  @override
  String get logFolderErrorDescription => 'Kunne ikke ændre logmappe!';

  @override
  String get imageFolderErrorDescription => 'Kunne ikke ændre billedmappe!';

  @override
  String get syncErrorDescription =>
      'Failed to sync with the external location!';

  @override
  String get backupErrorDescription => 'Kunne ikke oprette sikkerhedskopi!';

  @override
  String get restoreErrorDescription => 'Kunne ikke gendanne sikkerhedskopi!';

  @override
  String get settingsBackupRestoreTitle => 'Sikkerhedskopiering og gendannelse';

  @override
  String get settingsBackup => 'Sikkerhedskopiér';

  @override
  String get settingsRestore => 'Gendan';

  @override
  String get settingsRestorePromptDescription =>
      'Gendannelse af en sikkerhedskopi overskriver dine eksisterende data!';

  @override
  String get settingsBackupPasswordProtect => 'Password Protect Backups';

  @override
  String get backupEncryptedTitle => 'Encrypted Backup';

  @override
  String get backupEncryptedContent => 'This backup is password protected.';

  @override
  String get settingsAutoBackup => 'Automatic Backups';

  @override
  String get settingsAutoBackupLocation => 'Backup Location';

  @override
  String get settingsAutoBackupInterval => 'Backup Interval';

  @override
  String get settingsAutoBackupIntervalDaily => 'Daily';

  @override
  String get settingsAutoBackupIntervalWeekly => 'Weekly';

  @override
  String get settingsAutoBackupIntervalMonthly => 'Monthly';

  @override
  String get settingsAutoBackupMaxCount => 'Backups To Keep';

  @override
  String get settingsAutoBackupRequireCharging => 'Only While Charging';

  @override
  String settingsBackupLast(Object time) {
    return 'Last backup $time';
  }

  @override
  String get settingsBackupNever => 'Never backed up';

  @override
  String settingsAutoBackupNext(Object time) {
    return 'Next backup $time';
  }

  @override
  String get settingsAutoBackupKeepAll => 'All';

  @override
  String get autoBackupFailedTitle => 'Backup Failed';

  @override
  String tranferStatus(Object percent) {
    return 'Overfører… $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'Opretter sikkerhedskopi… $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'Gendanner sikkerhedskopi… $percent%';
  }

  @override
  String encryptingBackupStatus(Object percent) {
    return 'Encrypting Backup… $percent%';
  }

  @override
  String decryptingBackupStatus(Object percent) {
    return 'Decrypting Backup… $percent%';
  }

  @override
  String get cleanUpStatus => 'Rydder op…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'Migrating photos… $current/$total';
  }

  @override
  String get settingsExport => 'Eksportér';

  @override
  String get settingsExportToAnotherFormat => 'Export To Another Format';

  @override
  String get settingsExportFormatDescription =>
      'This should not be used as a backup!';

  @override
  String get exportLogs => 'Eksportér logs';

  @override
  String get exportImages => 'Eksportér billeder';

  @override
  String get exportIncludeTitle => 'Include';

  @override
  String get settingsImport => 'Importér';

  @override
  String get settingsImportFromAnotherApp => 'Importér fra en anden app';

  @override
  String get settingsTranslateCallToAction =>
      'Alle burde have adgang til en dagbog!';

  @override
  String get settingsHelpTranslate => 'Hjælp med at oversætte';

  @override
  String get importLogs => 'Importér logs';

  @override
  String get importImages => 'Importér billeder';

  @override
  String get logFormatTitle => 'Vælg format';

  @override
  String get logFormatDescription =>
      'En anden apps format understøtter muligvis ikke alle funktioner. Dette påvirker ikke eksisterende logs!';

  @override
  String get formatDailyYouJson => 'Daily You (JSON)';

  @override
  String get formatDaybook => 'Daybook';

  @override
  String get formatDaylio => 'Daylio';

  @override
  String get formatDayOne => 'Day One';

  @override
  String get formatDiarium => 'Diarium';

  @override
  String get formatDiaro => 'Diaro';

  @override
  String get formatMyBrain => 'My Brain';

  @override
  String get formatOneShot => 'OneShot';

  @override
  String get formatPixels => 'Pixels';

  @override
  String get formatMarkdown => 'Markdown';

  @override
  String get formatCsv => 'CSV';

  @override
  String get formatJson => 'JSON';

  @override
  String get settingsDeleteAllLogsTitle => 'Slet alle logs';

  @override
  String get settingsDeleteAllLogsDescription =>
      'Vil du slette alle dine logs?';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'Indtast \'$prompt\' for at bekræfte. Dette kan ikke fortrydes!';
  }

  @override
  String get settingsLanguageTitle => 'Sprog';

  @override
  String get settingsAppLanguageTitle => 'App Language';

  @override
  String get settingsOverrideAppLanguageTitle => 'Override App Language';

  @override
  String get settingsSecurityTitle => 'Security';

  @override
  String get settingsSecurityRequirePassword => 'Require Password';

  @override
  String get settingsSecurityEnterPassword => 'Enter Password';

  @override
  String get settingsSecuritySetPassword => 'Set Password';

  @override
  String get settingsSecurityChangePassword => 'Change Password';

  @override
  String get settingsSecurityPassword => 'Password';

  @override
  String get settingsSecurityConfirmPassword => 'Confirm Password';

  @override
  String get settingsSecurityOldPassword => 'Old Password';

  @override
  String get settingsSecurityIncorrectPassword => 'Incorrect Password';

  @override
  String get settingsSecurityPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get settingsSecurityPasswordWarning =>
      'If you forget it, you won\'t be able to open Daily You.';

  @override
  String get requiredPrompt => 'Required';

  @override
  String get settingsSecurityBiometricUnlock => 'Biometric Unlock';

  @override
  String get unlockAppPrompt => 'Unlock the app';

  @override
  String get settingsAboutTitle => 'Om';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsLicense => 'Licens';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'Kildekode';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Licenses';

  @override
  String get settingsMadeWithLove => 'Lavet med ❤️';

  @override
  String get settingsConsiderSupporting => 'overvej at støtte';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You is open-source';

  @override
  String get supportBannerFeedbackPrompt => 'Share your feedback';

  @override
  String get imagesTitle => 'Images';

  @override
  String get audioTitle => 'Audio';

  @override
  String get videoTitle => 'Video';

  @override
  String get tagMoodTitle => 'Humør';

  @override
  String get calendarTagDisplayLabel => 'Tag';

  @override
  String get selectTagTitle => 'Select Tag';

  @override
  String get labelPresentLabel => 'Present';

  @override
  String get labelAbsentLabel => 'Absent';

  @override
  String get labelCoverageLabel => 'Coverage';

  @override
  String chartDistributionTitle(Object tag) {
    return '$tag Distribution';
  }

  @override
  String get shareAddToLogPickerTitle => 'Choose a log';

  @override
  String get attachmentAddErrorDescription => 'Failed to add attachment!';

  @override
  String get attachmentLoadFailed => 'Could not open this attachment';

  @override
  String get attachmentNoAppToOpen => 'No app can open this attachment';

  @override
  String get recorderDiscardTitle => 'Discard recording?';

  @override
  String get recorderDiscardDescription => 'This recording will be deleted.';

  @override
  String get recorderDiscardAction => 'Discard';

  @override
  String get recorderPermissionDenied =>
      'Microphone permission is required to record audio';

  @override
  String get recorderErrorDescription => 'Failed to record audio!';

  @override
  String get gallerySelectAll => 'Select all';

  @override
  String get gallerySelectAction => 'Select';

  @override
  String get galleryOpenAction => 'Open';

  @override
  String deleteLogsMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count logs? Their attachments are removed with them.',
      one: 'Delete $count log? Its attachments are removed with it.',
    );
    return '$_temp0';
  }

  @override
  String get newLogAction => 'New Log';

  @override
  String get removeTagsTitle => 'Remove Tags';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesDescription => 'Your changes will be lost.';

  @override
  String get applyButtonLabel => 'Apply';

  @override
  String addTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add the chosen tags to $count logs?',
      one: 'Add the chosen tags to $count log?',
    );
    return '$_temp0';
  }

  @override
  String removeTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove the chosen tags from $count logs?',
      one: 'Remove the chosen tags from $count log?',
    );
    return '$_temp0';
  }

  @override
  String selectPartialMatchesMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also select $count partial matches?',
      one: 'Also select $count partial match?',
    );
    return '$_temp0';
  }

  @override
  String get selectExactMatchesOnly => 'Exact only';

  @override
  String get selectIncludingPartialMatches => 'Include';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingFinish => 'Start journaling';

  @override
  String get onboardingImportTitle => 'Coming from another app?';

  @override
  String get onboardingImportDescription =>
      'Bring your existing logs, or start fresh.';

  @override
  String get onboardingStorageNote => 'You can change these later in Settings.';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Daily You';

  @override
  String get onboardingWelcomeDescription => 'Every day is worth remembering.';

  @override
  String get onboardingRemindersTitle => 'Make it a habit';

  @override
  String get onboardingStorageTitle => 'Keep your logs safe';

  @override
  String get onboardingRestore => 'Restore from a backup';

  @override
  String get onboardingMoodsCustomize => 'Customize moods';

  @override
  String get onboardingRemindersDescription =>
      'Set random or scheduled reminders to capture your day.';

  @override
  String get permissionDeniedTitle => 'Permission needed';

  @override
  String get settingsAutoBackupNotificationsRequired =>
      'Automatic backups need the notification permission so they can run in the background.';

  @override
  String get settingsRemindersNotificationsRequired =>
      'Reminders need the notification permission.';

  @override
  String get storagePermissionDenied =>
      'Choosing a folder needs the storage permission.';

  @override
  String get statsYearInPixelsTitle => 'Year in Pixels';

  @override
  String get settingsPluginsTitle => 'Plugins';

  @override
  String get pluginsDescription =>
      'Plugins add more formats to import from and export to. They can\'t connect to the internet.';

  @override
  String get pluginInstall => 'Install Plugin';

  @override
  String get pluginInstallErrorDescription => 'Failed to install plugin!';

  @override
  String get pluginInstallWarning =>
      'Only install plugins you trust. An import plugin can read the file you choose, and an export plugin can read the logs you export.';

  @override
  String get pluginInstallConfirm => 'Install';

  @override
  String pluginRemoveDescription(String name) {
    return 'Do you want to remove $name?';
  }
}
