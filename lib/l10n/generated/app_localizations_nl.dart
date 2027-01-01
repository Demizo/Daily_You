// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'Log vandaag!';

  @override
  String get dailyReminderDescription => 'Schrijf je dagelijkse log…';

  @override
  String get actionTakePhoto => 'Trek foto';

  @override
  String get actionTakeVideo => 'Take video';

  @override
  String get actionRecordAudio => 'Record audio';

  @override
  String get actionAddImage => 'Add image';

  @override
  String get actionAddVideo => 'Add video';

  @override
  String get actionAddAudio => 'Add audio';

  @override
  String get actionToday => 'Vandaag';

  @override
  String get actionOtherDay => 'Andere dag';

  @override
  String get pageHomeTitle => 'Start';

  @override
  String get jumpToMonthTitle => 'Spring naar maand';

  @override
  String get jumpToLogTitle => 'Jump to log';

  @override
  String get flashbacksTitle => 'Terugblikken';

  @override
  String get settingsFlashbacksExcludeBadDays => 'Sluit slechte dagen uit';

  @override
  String get flaskbacksEmpty => 'Nog geen terugblikken…';

  @override
  String get flashbackGoodDay => 'Een goede dag';

  @override
  String get flashbackRandomDay => 'Een willekeurige dag';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken geleden',
      one: '$count week geleden',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden geleden',
      one: '$count maand geleden',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaren geleden',
      one: '$count jaar geleden',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'On This Day';

  @override
  String get pageGalleryTitle => 'Galerij';

  @override
  String get searchLogsHint => 'Doorzoek logboeken…';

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
      other: '$count woorden',
      one: '$count woord',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'Geen logs te tonen…';

  @override
  String get noResults => 'No Results…';

  @override
  String get sortDateTitle => 'Datum';

  @override
  String get sortOrderAscendingTitle => 'Oplopend';

  @override
  String get sortOrderDescendingTitle => 'Aflopend';

  @override
  String get pageStatisticsTitle => 'Statistieken';

  @override
  String get statisticsNotEnoughData => 'Niet genoeg data…';

  @override
  String get statisticsRangeOneMonth => '1 maand';

  @override
  String get statisticsRangeSixMonths => '6 maanden';

  @override
  String get statisticsRangeOneYear => '1 jaar';

  @override
  String get statisticsRangeAllTime => 'Alles';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag Samenvatting';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag per dag';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag Over Time';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return 'Influences $tag';
  }

  @override
  String get chartGroupingLabel => 'Group by';

  @override
  String get chartGroupingDay => 'Day';

  @override
  String get chartGroupingWeek => 'Week';

  @override
  String get chartGroupingMonth => 'Month';

  @override
  String get chartGroupingYear => 'Year';

  @override
  String get chartSmoothingLabel => 'Smoothing';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Huidige reeks $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Langste reeks $count',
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
      other: 'Dagen sinds een slechte dag $count',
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
  String get statsLongestStreakTitle => 'Longest Streak';

  @override
  String get statsWritingTitle => 'Writing';

  @override
  String get statsWordsPerLogTitle => 'Words per Log';

  @override
  String get statsWordsPerDayTitle => 'Words per Day';

  @override
  String get statsLongestLogTitle => 'Longest Log';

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
  String get statsAverageTitle => 'Average';

  @override
  String get statsHighestTitle => 'Highest';

  @override
  String get statsLowestTitle => 'Lowest';

  @override
  String get statsDaysLoggedTitle => 'Days Logged';

  @override
  String get statsOfDaysLabel => 'of Days';

  @override
  String get statsCustomizeTitle => 'Customize';

  @override
  String get errorExternalStorageAccessTitle =>
      'Geen toegang tot externe opslag';

  @override
  String get errorExternalStorageAccessDescription =>
      'Als je netwerkopslag gebruikt, zorg ervoor dat de service online is en dat je netwerktoegang hebt.\n\nHet kan ook zijn dat de app privileges voor de externe map is verloren. Ga naar instellingen en selecteer de externe map om toegang te geven.\n\nWaarschuwing, veranderingen worden niet gesynchroniseerd totdat je toegang tot de externe opslag hersteld!';

  @override
  String get errorExternalStorageAccessContinue =>
      'Ga door met lokale database';

  @override
  String get databaseMigrationErrorTitle => 'Couldn\'t Move Your Data';

  @override
  String get databaseMigrationErrorDescription =>
      'Your entries are safe but couldn\'t be moved to the app\'s storage.\n\nTry again, and report the issue if it keeps happening.';

  @override
  String get databaseMigrationErrorRetry => 'Retry';

  @override
  String get databaseNewerErrorTitle => 'Update Required';

  @override
  String get databaseNewerErrorDescription =>
      'Your data was saved by a newer version of Daily You. This version can\'t open it safely. Update the app to continue.';

  @override
  String get errorReport => 'Report Issue';

  @override
  String get lastModified => 'Gewijzigd';

  @override
  String get writeSomethingHint => 'Schrijf iets op…';

  @override
  String get titleHint => 'Titel…';

  @override
  String get deleteLogTitle => 'Verwijder log';

  @override
  String get deleteLogDescription =>
      'Weet je zeker dat je deze log wil verwijderen?';

  @override
  String get deletePhotoTitle => 'Verwijder foto';

  @override
  String get deletePhotoDescription =>
      'Weet je zeker dat je deze foto wil verwijderen?';

  @override
  String get deleteAttachmentTitle => 'Delete Attachment';

  @override
  String get deleteAttachmentDescription =>
      'Do you want to delete this attachment?';

  @override
  String get largeAttachmentWarningTitle => 'Large attachment';

  @override
  String get largeAttachmentWarningDescription =>
      'This attachment is large and will increase your backup size.';

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get pageSettingsTitle => 'Instellingen';

  @override
  String get settingsAppearanceTitle => 'Uiterlijk';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get settingsPureBlack => 'Pure black dark mode';

  @override
  String get settingsFirstDayOfWeek => 'Eerste dag van de week';

  @override
  String get settingsCalendarSystem => 'Calendar System';

  @override
  String get calendarSystemGregorian => 'Gregorian';

  @override
  String get calendarSystemJalali => 'Jalali';

  @override
  String get settingsUseSystemAccentColor =>
      'Gebruik accentkleur van het systeem';

  @override
  String get settingsCustomAccentColor => 'Eigen accentkleur';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar => 'Toon Markdown werkbalk';

  @override
  String get settingsShowFlashbacks => 'Toon terugblikken';

  @override
  String get settingsChangeMoodIcons => 'Wijzig humeuriconen';

  @override
  String get moodIconPrompt => 'Voer een icoon in';

  @override
  String get moodVeryUnpleasant => 'Very Unpleasant';

  @override
  String get moodUnpleasant => 'Unpleasant';

  @override
  String get moodNeutral => 'Neutral';

  @override
  String get moodPleasant => 'Pleasant';

  @override
  String get moodVeryPleasant => 'Very Pleasant';

  @override
  String get settingsFlashbacksViewLayout => 'Flashbacks View Layout';

  @override
  String get settingsGalleryViewLayout => 'Gallery View Layout';

  @override
  String get settingsHideImagesInGallery => 'Hide Images In Gallery';

  @override
  String get settingsHideImages => 'Hide Images';

  @override
  String get pageCalendarTitle => 'Calendar';

  @override
  String get viewLayoutList => 'List';

  @override
  String get viewLayoutGrid => 'Raster';

  @override
  String get settingsNotificationsTitle => 'Meldingen';

  @override
  String get settingsDailyReminderOnboarding =>
      'Zet dagelijkse herinneringen aan om consistent te blijven!';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'De \'plan alarmen\' toestemming zal aangevraagd worden om de herinnering op een willekeurig moment of op je gewenste tijd te sturen.';

  @override
  String get settingsDailyReminderTitle => 'Dagelijkse herinnering';

  @override
  String get settingsOnThisDayDescription => 'Revisit past memories';

  @override
  String get settingsDailyReminderDescription =>
      'Iedere dag een kleine herinnering';

  @override
  String get settingsReminderTime => 'Herinneringstijd';

  @override
  String get settingsFixedReminderTimeTitle => 'Vaste herinneringstijd';

  @override
  String get settingsFixedReminderTimeDescription =>
      'Kies een vaste tijd voor de herinnering';

  @override
  String get settingsExactAlarmsTitle => 'Allow exact alarms?';

  @override
  String get settingsExactAlarmsDescription =>
      'Alarms may be delayed by several minutes unless you allow exact alarms.';

  @override
  String get settingsAlwaysSendReminderTitle => 'Stuur altijd een herinnering';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'Stuur ook een herinnering als er al gelogd is';

  @override
  String get settingsCustomizeNotificationTitle => 'Meldingen aanpassen';

  @override
  String get settingsTemplatesTitle => 'Sjablonen';

  @override
  String get settingsDefaultTemplate => 'Standaardsjabloon';

  @override
  String get manageTemplates => 'Sjablonen beheren';

  @override
  String get addTemplate => 'Sjabloon toevoegen';

  @override
  String get newTemplate => 'Nieuw sjabloon';

  @override
  String get noTemplateTitle => 'Geen';

  @override
  String get noTemplatesDescription => 'Nog geen sjablonen aangemaakt…';

  @override
  String get templateVariableTime => 'Time';

  @override
  String get templateDefaultTimestampTitle => 'Timestamp';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => 'Day Summary';

  @override
  String get templateDefaultSummaryBody => '### Summary\n- \n\n### Quote\n> ';

  @override
  String get templateDefaultReflectionTitle => 'Reflection';

  @override
  String get templateDefaultReflectionBody =>
      '### What did you enjoy about today?\n- \n\n### What are you thankful for?\n- \n\n### What are you looking forward to?\n- ';

  @override
  String get settingsTagsTitle => 'Tags';

  @override
  String get manageTags => 'Manage Tags';

  @override
  String get tagTypeLabelTitle => 'Label';

  @override
  String get tagTypeTrackerTitle => 'Tracker';

  @override
  String get nameHint => 'Name';

  @override
  String get tagColorLabel => 'Color';

  @override
  String get iconPickerTitle => 'Choose Icon';

  @override
  String get iconPickerIconsTab => 'Icons';

  @override
  String get iconPickerCustomTab => 'Custom';

  @override
  String get iconPickerSearchHint => 'Search icons…';

  @override
  String get colorPickerTitle => 'Choose Color';

  @override
  String get colorPickerPaletteTab => 'Colors';

  @override
  String get iconGroupMoodPeople => 'Mood & People';

  @override
  String get iconGroupHealth => 'Health';

  @override
  String get iconGroupWorkFinance => 'Work & Finance';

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
  String get settingsStorageTitle => 'Opslag';

  @override
  String get settingsImageQuality => 'Afbeeldingskwaliteit';

  @override
  String get settingsMediaQualityTitle => 'Media Quality';

  @override
  String get imageQualityHigh => 'Hoog';

  @override
  String get imageQualityMedium => 'Middel';

  @override
  String get imageQualityLow => 'Laag';

  @override
  String get imageQualityNoCompression => 'Geen compressie';

  @override
  String get settingsStorageUsage => 'Storage Usage';

  @override
  String get settingsLogFolder => 'Logmap';

  @override
  String get settingsImageFolder => 'Afbeeldingsmap';

  @override
  String get settingsExternalSyncTitle => 'Sync with External Location';

  @override
  String get chooseFolderHint => 'Choose a folder';

  @override
  String get warningTitle => 'Waarschuwing';

  @override
  String get logFolderWarningDescription =>
      'Als de geselecteerde map al een \'daily_you.db\' bestand bevat, zal het gebruikt worden om je bestaande logs te overschrijven!';

  @override
  String get errorTitle => 'Fout';

  @override
  String get logFolderErrorDescription => 'Kan de logmap niet wijzigen!';

  @override
  String get imageFolderErrorDescription =>
      'Kan de afbeeldingsmap niet wijzigen!';

  @override
  String get syncErrorDescription =>
      'Failed to sync with the external location!';

  @override
  String get backupErrorDescription => 'Kan geen back-up maken!';

  @override
  String get restoreErrorDescription => 'Kan back-up niet herstellen!';

  @override
  String get settingsBackupRestoreTitle => 'Back-up & Herstellen';

  @override
  String get settingsBackup => 'Back-up';

  @override
  String get settingsRestore => 'Herstellen';

  @override
  String get settingsRestorePromptDescription =>
      'Het herstellen van een back-up zal je huidige data overschrijven!';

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
    return 'Overzetten... $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'Back-up maken... $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'Back-up herstellen... $percent%';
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
  String get cleanUpStatus => 'Schoonmaken…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'Migrating photos… $current/$total';
  }

  @override
  String get settingsExport => 'Export';

  @override
  String get settingsExportToAnotherFormat =>
      'Exporteren naar een ander formaat';

  @override
  String get settingsExportFormatDescription =>
      'Dit zou niet als een back-up gebruikt moeten worden!';

  @override
  String get exportLogs => 'Export Logs';

  @override
  String get exportImages => 'Export Images';

  @override
  String get exportIncludeTitle => 'Include';

  @override
  String get settingsImport => 'Import';

  @override
  String get settingsImportFromAnotherApp => 'Importeer vanuit een andere app';

  @override
  String get settingsTranslateCallToAction =>
      'Iedereen zou toegang tot een dagboek moeten hebben!';

  @override
  String get settingsHelpTranslate => 'Help vertalen';

  @override
  String get importLogs => 'Import Logs';

  @override
  String get importImages => 'Import Images';

  @override
  String get logFormatTitle => 'Kies formaat';

  @override
  String get logFormatDescription =>
      'Het formaat van een andere app ondersteunt mogelijk niet alle functies. Meld eventuele problemen, aangezien formaten van derden op ieder moment kunnen veranderen. Dit heeft geen invloed op bestaande logs!';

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
  String get settingsDeleteAllLogsTitle => 'Verwijder alle logs';

  @override
  String get settingsDeleteAllLogsDescription =>
      'Weet je zeker dat je alle logs wilt verwijderen?';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'Voer \'$prompt\' in om te bevestigen. Dit kan niet ongedaan worden gemaakt!';
  }

  @override
  String get settingsLanguageTitle => 'Taal';

  @override
  String get settingsAppLanguageTitle => 'Taal van de app';

  @override
  String get settingsOverrideAppLanguageTitle =>
      'Overschrijf de taal van de app';

  @override
  String get settingsSecurityTitle => 'Beveiliging';

  @override
  String get settingsSecurityRequirePassword => 'Vereis wachtwoord';

  @override
  String get settingsSecurityEnterPassword => 'Voer wachtwoord in';

  @override
  String get settingsSecuritySetPassword => 'Stel wachtwoord in';

  @override
  String get settingsSecurityChangePassword => 'Verander wachtwoord';

  @override
  String get settingsSecurityPassword => 'Wachtwoord';

  @override
  String get settingsSecurityConfirmPassword => 'Bevestig wachtwoord';

  @override
  String get settingsSecurityOldPassword => 'Oud wachtwoord';

  @override
  String get settingsSecurityIncorrectPassword => 'Onjuist wachtwoord';

  @override
  String get settingsSecurityPasswordsDoNotMatch =>
      'Wachtwoorden komen niet overeen';

  @override
  String get settingsSecurityPasswordWarning =>
      'If you forget it, you won\'t be able to open Daily You.';

  @override
  String get requiredPrompt => 'Vereist';

  @override
  String get settingsSecurityBiometricUnlock => 'Biometrische ontgrendeling';

  @override
  String get unlockAppPrompt => 'Ontgrendel de app';

  @override
  String get settingsAboutTitle => 'Over';

  @override
  String get settingsVersion => 'Versie';

  @override
  String get settingsLicense => 'Licentie';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'Broncode';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Licenses';

  @override
  String get settingsMadeWithLove => 'Gemaakt met ❤️';

  @override
  String get settingsConsiderSupporting => 'overweeg te ondersteunen';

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
  String get tagMoodTitle => 'Humeur';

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
