// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'Heute eintragen!';

  @override
  String get dailyReminderDescription => 'Mache deinen täglichen Eintrag…';

  @override
  String get actionTakePhoto => 'Foto machen';

  @override
  String get actionTakeVideo => 'Video aufnehmen';

  @override
  String get actionRecordAudio => 'Audio aufnehmen';

  @override
  String get actionAddImage => 'Bild hinzufügen';

  @override
  String get actionAddVideo => 'Video hinzufügen';

  @override
  String get actionAddAudio => 'Audio hinzufügen';

  @override
  String get actionToday => 'Heute';

  @override
  String get actionOtherDay => 'Anderer Tag';

  @override
  String get pageHomeTitle => 'Start';

  @override
  String get jumpToMonthTitle => 'Springe zu Monat';

  @override
  String get jumpToLogTitle => 'Wechsle zum Eintrag';

  @override
  String get flashbacksTitle => 'Rückblicke';

  @override
  String get settingsFlashbacksExcludeBadDays => 'Schlechte Tage ausschließen';

  @override
  String get flaskbacksEmpty => 'Bis jetzt keine Rückblicke…';

  @override
  String get flashbackGoodDay => 'Ein guter Tag';

  @override
  String get flashbackRandomDay => 'Zufälliger Tag';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen her',
      one: '$count Woche her',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate her',
      one: '$count Monat her',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre her',
      one: '$count Jahr her',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'An diesem Tag';

  @override
  String get pageGalleryTitle => 'Galerie';

  @override
  String get searchLogsHint => 'Einträge durchsuchen …';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '$count Eintrag',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wörter',
      one: '$count Wort',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'Keine Einträge vorhanden …';

  @override
  String get noResults => 'Keine Ergebnisse…';

  @override
  String get sortDateTitle => 'Datum';

  @override
  String get sortOrderAscendingTitle => 'Aufsteigend';

  @override
  String get sortOrderDescendingTitle => 'Absteigend';

  @override
  String get pageStatisticsTitle => 'Statistiken';

  @override
  String get statisticsNotEnoughData => 'Nicht genügend Daten …';

  @override
  String get statisticsRangeOneMonth => '1 Monat';

  @override
  String get statisticsRangeSixMonths => '6 Monate';

  @override
  String get statisticsRangeOneYear => '1 Jahr';

  @override
  String get statisticsRangeAllTime => 'Gesamt';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag Übersicht';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag pro Tag';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag Über die Zeit';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return 'Influences $tag';
  }

  @override
  String get chartGroupingLabel => 'Gruppieren nach';

  @override
  String get chartGroupingDay => 'Tag';

  @override
  String get chartGroupingWeek => 'Woche';

  @override
  String get chartGroupingMonth => 'Monat';

  @override
  String get chartGroupingYear => 'Jahr';

  @override
  String get chartSmoothingLabel => 'Glättung';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aktuell Serie $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Längste Serie $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Großartige Tage $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage seit einem schlechten Tag $count',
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
      'Kann nicht auf externen Speicher zugreifen';

  @override
  String get errorExternalStorageAccessDescription =>
      'Wenn Sie Netzwerkspeicher verwenden, stellen Sie sicher, dass der Dienst online ist und Sie Zugriff auf das Netzwerk haben.\n\nAndernfalls hat die App möglicherweise die Berechtigungen für den externen Ordner verloren. Gehen Sie zu den Einstellungen und wählen Sie den externen Ordner erneut aus, um den Zugriff zu gewähren.\n\nAchtung: Änderungen werden erst synchronisiert, wenn Sie den Zugriff auf den externen Speicherort wiederherstellen!';

  @override
  String get errorExternalStorageAccessContinue =>
      'Weiter mit lokaler Datenbank';

  @override
  String get databaseMigrationErrorTitle => 'Konnte Daten nicht verschieben';

  @override
  String get databaseMigrationErrorDescription =>
      'Deine Einträge sind sicher, konnten aber nicht in den Appspeicher verschoben werden.\n\nVersuche es erneut und melde das Problem, sofern es weiterhin auftritt.';

  @override
  String get databaseMigrationErrorRetry => 'Erneut versuchen';

  @override
  String get databaseNewerErrorTitle => 'Aktualisierung benötigt';

  @override
  String get databaseNewerErrorDescription =>
      'Deine Daten wurden in einer neueren Version von Daily You gespeichert. Diese Version kann sie nicht sicher öffnen. Aktualisiere die App, um fortzufahren.';

  @override
  String get errorReport => 'Problem melden';

  @override
  String get lastModified => 'Geändert';

  @override
  String get writeSomethingHint => 'Schreibe etwas …';

  @override
  String get titleHint => 'Titel…';

  @override
  String get deleteLogTitle => 'Eintrag löschen';

  @override
  String get deleteLogDescription => 'Möchtest du diesen Eintrag löschen?';

  @override
  String get deletePhotoTitle => 'Foto löschen';

  @override
  String get deletePhotoDescription => 'Möchtest du das Foto löschen?';

  @override
  String get deleteAttachmentTitle => 'Anhang löschen';

  @override
  String get deleteAttachmentDescription =>
      'Möchtest du diesen Anhang löschen?';

  @override
  String get largeAttachmentWarningTitle => 'Großer Anhang';

  @override
  String get largeAttachmentWarningDescription =>
      'Dieser Anhang ist groß und wird deine Backup vergößern.';

  @override
  String get dontShowAgain => 'Nicht erneut anzeigen';

  @override
  String get pageSettingsTitle => 'Einstellungen';

  @override
  String get settingsAppearanceTitle => 'Aussehen';

  @override
  String get settingsTheme => 'Farbschema';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get settingsPureBlack => 'Pure black dark mode';

  @override
  String get settingsFirstDayOfWeek => 'Erster Tag der Woche';

  @override
  String get settingsCalendarSystem => 'Kalendersystem';

  @override
  String get calendarSystemGregorian => 'Gregorianisch';

  @override
  String get calendarSystemJalali => 'Jalali';

  @override
  String get settingsUseSystemAccentColor => 'System-Akzentfarbe verwenden';

  @override
  String get settingsCustomAccentColor => 'Eigene Akzentfarbe';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar => 'Zeige Markdown Werkzeugleiste';

  @override
  String get settingsShowFlashbacks => 'Zeige Rückblicke';

  @override
  String get settingsChangeMoodIcons => 'Stimmungssymbole ändern';

  @override
  String get moodIconPrompt => 'Symbol hier eingeben';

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
  String get settingsFlashbacksViewLayout => 'Layout der Rückblicksansicht';

  @override
  String get settingsGalleryViewLayout => 'Galerieansichts-Layout';

  @override
  String get settingsHideImagesInGallery => 'Bilder in der Galerie verbergen';

  @override
  String get settingsHideImages => 'Bilder verbergen';

  @override
  String get pageCalendarTitle => 'Kalender';

  @override
  String get viewLayoutList => 'Liste';

  @override
  String get viewLayoutGrid => 'Raster';

  @override
  String get settingsNotificationsTitle => 'Benachrichtigung';

  @override
  String get settingsDailyReminderOnboarding =>
      'Aktivieren Sie tägliche Erinnerungen um Konstant Einträge zu machen!';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'Die Berechtigung \"Planen von genauen Weckern\" wird angefragt, um eine Errinnerung an dich zu einer zufälligen Zeit oder zu deiner ausgewählten Zeit zu senden.';

  @override
  String get settingsDailyReminderTitle => 'Tägliche Erinnerung';

  @override
  String get settingsOnThisDayDescription => 'Erlebe alte Erinnerungen neu';

  @override
  String get settingsDailyReminderDescription =>
      'Eine kleine Erinnerung jeden Tag';

  @override
  String get settingsReminderTime => 'Erinnerungszeit';

  @override
  String get settingsFixedReminderTimeTitle => 'Feste Erinnerungszeit';

  @override
  String get settingsFixedReminderTimeDescription =>
      'Wähle eine feste Zeit für die Erinnerung';

  @override
  String get settingsExactAlarmsTitle => 'Allow exact alarms?';

  @override
  String get settingsExactAlarmsDescription =>
      'Alarms may be delayed by several minutes unless you allow exact alarms.';

  @override
  String get settingsAlwaysSendReminderTitle => 'Erinnerung immer zeigen';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'Sende Erinnerungen, auch wenn ein Eintrag schon angefangen wurde';

  @override
  String get settingsCustomizeNotificationTitle =>
      'Benachrichtigungen Bearbeiten';

  @override
  String get settingsTemplatesTitle => 'Vorlagen';

  @override
  String get settingsDefaultTemplate => 'Standardvorlage';

  @override
  String get manageTemplates => 'Vorlagen verwalten';

  @override
  String get addTemplate => 'Vorlage hinzufügen';

  @override
  String get newTemplate => 'Neu Vorlage';

  @override
  String get noTemplateTitle => 'Keine';

  @override
  String get noTemplatesDescription => 'Noch keine Vorlagen erstellt…';

  @override
  String get templateVariableTime => 'Uhrzeit';

  @override
  String get templateDefaultTimestampTitle => 'Zeitstempel';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => 'Tageszusammenfassung';

  @override
  String get templateDefaultSummaryBody =>
      '### Zusammenfassung\n- \n\n### Zitat\n> ';

  @override
  String get templateDefaultReflectionTitle => 'Rückblick';

  @override
  String get templateDefaultReflectionBody =>
      '### Was hat dir heute spaß gemachty?\n- \n\n### Wofür bist du heute Dankbar?\n- \n\n### Worauf Freist du dich?\n- ';

  @override
  String get settingsTagsTitle => 'Schlagwörter';

  @override
  String get manageTags => 'Schlagwörter verwalten';

  @override
  String get tagTypeLabelTitle => 'Beschriftung';

  @override
  String get tagTypeTrackerTitle => 'Tracker';

  @override
  String get nameHint => 'Name';

  @override
  String get tagColorLabel => 'Farbe';

  @override
  String get iconPickerTitle => 'Symbol wählen';

  @override
  String get iconPickerIconsTab => 'Symbole';

  @override
  String get iconPickerCustomTab => 'Benutzerdefiniert';

  @override
  String get iconPickerSearchHint => 'Symbole suchen…';

  @override
  String get colorPickerTitle => 'Farbe auswählen';

  @override
  String get colorPickerPaletteTab => 'Farben';

  @override
  String get iconGroupMoodPeople => 'Stimmung & Personen';

  @override
  String get iconGroupHealth => 'Gesundheit';

  @override
  String get iconGroupWorkFinance => 'Arbeit & Finanzen';

  @override
  String get iconGroupHabitsGoals => 'Gewohnheiten & Ziele';

  @override
  String get iconGroupNature => 'Natur';

  @override
  String get iconGroupFoodDrink => 'Essen & Trinken';

  @override
  String get iconGroupHome => 'Start';

  @override
  String get iconGroupTravel => 'Reisen';

  @override
  String get iconGroupSymbols => 'Symbole';

  @override
  String get tagCategoryLabel => 'Kategorie';

  @override
  String get tagLabel => 'Schlagwort';

  @override
  String get tagCategoryUncategorized => 'Nicht kategorisiert';

  @override
  String get newCategoryTitle => 'Neue Kategorie';

  @override
  String get shareButtonLabel => 'Teilen';

  @override
  String get importErrorDescription => 'Konnte Datei nicht importieren!';

  @override
  String get exportErrorDescription => 'Konnte Datei nicht exportieren!';

  @override
  String get deleteTitle => 'Löschen';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Es wird in $count Einträgen verwendet.',
      one: ' Es wird in 1 Eintrag verwendet.',
      zero: '',
    );
    return '„$name“ löschen?$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Ihre $count Schlagwörter werden auch gelöscht.',
      one: ' Ihr 1 Schlagwort wird auch gelöscht.',
      zero: '',
    );
    return '„$name“ löschen?$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return 'Lösche „$name“?';
  }

  @override
  String get filterTagsTitle => 'Filter';

  @override
  String get tagFilterModeAny => 'Beliebiges Schlagwort';

  @override
  String get tagFilterModeAll => 'Alle Schlagwörter';

  @override
  String get clearAllFilters => 'Alle leeren';

  @override
  String get noTagsFilterLabel => 'Keine Schlagwörter';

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
  String get addTagsTitle => 'Schlagwörter hinzufügen';

  @override
  String get addTagsSearchHint => 'Schlagwörter suchen…';

  @override
  String get tagPickerSortManualLabel => 'Manuelle Reihenfolge';

  @override
  String get tagPickerSortUsageLabel => 'Sortiere nach Nutzung';

  @override
  String get tagFavoriteName => 'Favorit';

  @override
  String get tagEnergyName => 'Energie';

  @override
  String get tagCategoryPeopleName => 'People';

  @override
  String get tagCategoryActivitiesName => 'Aktivitäten';

  @override
  String get tagExerciseName => 'Übungen';

  @override
  String get tagSocializingName => 'Gemeinschaft';

  @override
  String get tagHobbyName => 'Hobby';

  @override
  String get tagEntertainmentName => 'Unterhaltung';

  @override
  String get tagDiningName => 'Essen gehen';

  @override
  String get tagChoresName => 'Hausarbeiten';

  @override
  String get tagCategoryEmotionsName => 'Emotionen';

  @override
  String get tagExcitedName => 'Aufgeregt';

  @override
  String get tagGratefulName => 'Dankbar';

  @override
  String get tagCalmName => 'Ruhig';

  @override
  String get tagTiredName => 'Müde';

  @override
  String get tagAnxiousName => 'Ängstlich';

  @override
  String get tagAnnoyedName => 'Genervt';

  @override
  String get welcomeLogBodyText =>
      '## Willkommen bei Daily You\n\n> Jeder Tag ist es wert, in Erinnerung zu bleiben – halte ihn fest!\n\n**Daily You** ist kostenlos, [Open Source](https://github.com/Demizo/Daily_You) und wird von der Community unterstützt. Die App basiert auf der Überzeugung, dass dein Tagebuch dir gehören und kein Produkt sein sollte:\n\n- Keine Werbung\n- Keine gesperrten Funktionen\n- Kein Tracking und keine Datenerfassung\n\nEgal, ob du Tagebuch schreibst, nachdenkst oder einfach nur festhältst, was dich zum Lächeln gebracht hat: **Daily You** bietet dir einen privaten Raum, der _wirklich ganz dir gehört_.';

  @override
  String get settingsStorageTitle => 'Speicher & Synchronisation';

  @override
  String get settingsImageQuality => 'Bildqualität';

  @override
  String get settingsMediaQualityTitle => 'Medien-Qualität';

  @override
  String get imageQualityHigh => 'Hoch';

  @override
  String get imageQualityMedium => 'Mittel';

  @override
  String get imageQualityLow => 'Niedrig';

  @override
  String get imageQualityNoCompression => 'Keine Komprimierung';

  @override
  String get settingsStorageUsage => 'Speichernutzung';

  @override
  String get settingsLogFolder => 'Einträge Ordner';

  @override
  String get settingsImageFolder => 'Bild Ordner';

  @override
  String get settingsExternalSyncTitle => 'Nach Extern synchronisieren';

  @override
  String get chooseFolderHint => 'Ordner auswählen';

  @override
  String get warningTitle => 'Achtung';

  @override
  String get logFolderWarningDescription =>
      'Der ausgewählte Ordner enthält bereits eine \'daily_you.db\'-Datei, diese wird verwendet, um Ihre bestehenden Einträge zu überschreiben!';

  @override
  String get errorTitle => 'Fehler';

  @override
  String get logFolderErrorDescription =>
      'Eintragsordneränderung fehlgeschlagen!';

  @override
  String get imageFolderErrorDescription =>
      'Bilderordneränderung fehlgeschlagen!';

  @override
  String get syncErrorDescription => 'Fehler beim synchronisieren mit Extern!';

  @override
  String get backupErrorDescription => 'Sicherung Fehlgeschlagen!';

  @override
  String get restoreErrorDescription =>
      'Wiederherstellung der Sicherung Fehlgeschlagen!';

  @override
  String get settingsBackupRestoreTitle => 'Sichern & Wiederherstellen';

  @override
  String get settingsBackup => 'Sicherung';

  @override
  String get settingsRestore => 'Wiederherstellen';

  @override
  String get settingsRestorePromptDescription =>
      'Wiederherstellung einer Sicherung überschreibt vorhandene Daten!';

  @override
  String get settingsBackupPasswordProtect => 'Passwort geschützte Backups';

  @override
  String get backupEncryptedTitle => 'Verschlüsseltes Backup';

  @override
  String get backupEncryptedContent => 'Dieses Passwort ist passwortgeschützt.';

  @override
  String get settingsAutoBackup => 'Automatische Backups';

  @override
  String get settingsAutoBackupLocation => 'Speicherort des Backups';

  @override
  String get settingsAutoBackupInterval => 'Backup Interval';

  @override
  String get settingsAutoBackupIntervalDaily => 'Täglich';

  @override
  String get settingsAutoBackupIntervalWeekly => 'Wöchentlich';

  @override
  String get settingsAutoBackupIntervalMonthly => 'Monatlich';

  @override
  String get settingsAutoBackupMaxCount => 'Anzahl vorgehaltener Backups';

  @override
  String get settingsAutoBackupRequireCharging =>
      'Nur während des Ladevorgangs';

  @override
  String settingsBackupLast(Object time) {
    return 'Letztes Backup $time';
  }

  @override
  String get settingsBackupNever => 'noch kein Backup erstellt';

  @override
  String settingsAutoBackupNext(Object time) {
    return 'Nächstes Backup: $time';
  }

  @override
  String get settingsAutoBackupKeepAll => 'Alles';

  @override
  String get autoBackupFailedTitle => 'Backup gescheitert';

  @override
  String tranferStatus(Object percent) {
    return 'Übertragen ... $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'Erstelle Backup... $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'Stelle Sicherung wieder her ... $percent%';
  }

  @override
  String encryptingBackupStatus(Object percent) {
    return 'Backup wird verschlüsselt ...$percent%';
  }

  @override
  String decryptingBackupStatus(Object percent) {
    return 'Backup wird entschlüsselt ...$percent%';
  }

  @override
  String get cleanUpStatus => 'Aufräumen…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'Übertrage Fotos… $current/$total';
  }

  @override
  String get settingsExport => 'Exportieren';

  @override
  String get settingsExportToAnotherFormat => 'In anderes Format exportieren';

  @override
  String get settingsExportFormatDescription =>
      'Das sollte nicht als Backup verwendet werden!';

  @override
  String get exportLogs => 'Einträge Exportieren';

  @override
  String get exportImages => 'Bilder Exportieren';

  @override
  String get exportIncludeTitle => 'Titel einschließen';

  @override
  String get settingsImport => 'Importieren';

  @override
  String get settingsImportFromAnotherApp => 'Aus anderen App importieren';

  @override
  String get settingsTranslateCallToAction =>
      'Jede*r sollte das Recht auf einen Eintrag haben!';

  @override
  String get settingsHelpTranslate => 'Hilf übersetzen';

  @override
  String get importLogs => 'Einträge Importieren';

  @override
  String get importImages => 'Bilder Importieren';

  @override
  String get logFormatTitle => 'Format Auswählen';

  @override
  String get logFormatDescription =>
      'Die Formate anderer Apps könnten ggf. nicht alle Funktionen beinhalten. Bitte melde alle Probleme, da Formate anderer Apps sich jederzeit ändern können. Das wird sich nicht auf aktuelle Einträge auswirken!';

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
  String get settingsDeleteAllLogsTitle => 'Alle Einträge löschen';

  @override
  String get settingsDeleteAllLogsDescription =>
      'Möchtest du alle Einträge löschen?';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'Zum Bestätigen gib \'$prompt\' ein. Das kann nicht rückgängig gemacht werden!';
  }

  @override
  String get settingsLanguageTitle => 'Sprache';

  @override
  String get settingsAppLanguageTitle => 'App Sprache';

  @override
  String get settingsOverrideAppLanguageTitle => 'Überschreibe App Sprache';

  @override
  String get settingsSecurityTitle => 'Sicherheit';

  @override
  String get settingsSecurityRequirePassword => 'Benötige Passwort';

  @override
  String get settingsSecurityEnterPassword => 'Passwort eingeben';

  @override
  String get settingsSecuritySetPassword => 'Passwort setzen';

  @override
  String get settingsSecurityChangePassword => 'Ändere Passwort';

  @override
  String get settingsSecurityPassword => 'Passwort';

  @override
  String get settingsSecurityConfirmPassword => 'Bestätige Passwort';

  @override
  String get settingsSecurityOldPassword => 'Altes Passwort';

  @override
  String get settingsSecurityIncorrectPassword => 'Falsches Passwort';

  @override
  String get settingsSecurityPasswordsDoNotMatch =>
      'Passwörter sind nicht identisch';

  @override
  String get settingsSecurityPasswordWarning =>
      'If you forget it, you won\'t be able to open Daily You.';

  @override
  String get requiredPrompt => 'Notwendig';

  @override
  String get settingsSecurityBiometricUnlock => 'Biometrisch Entsperren';

  @override
  String get unlockAppPrompt => 'App entsperren';

  @override
  String get settingsAboutTitle => 'Über';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsLicense => 'Lizenz';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'Quellcode';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Lizenzen';

  @override
  String get settingsMadeWithLove => 'Mit ❤️ gemacht';

  @override
  String get settingsConsiderSupporting => 'unterstützen';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You is open-source';

  @override
  String get supportBannerFeedbackPrompt => 'Share your feedback';

  @override
  String get imagesTitle => 'Bilder';

  @override
  String get audioTitle => 'Audio';

  @override
  String get videoTitle => 'Video';

  @override
  String get tagMoodTitle => 'Stimmung';

  @override
  String get calendarTagDisplayLabel => 'Schlagwort';

  @override
  String get selectTagTitle => 'Schlagwort wählen';

  @override
  String get labelPresentLabel => 'Anwesend';

  @override
  String get labelAbsentLabel => 'Abwesend';

  @override
  String get labelCoverageLabel => 'Abdeckung';

  @override
  String chartDistributionTitle(Object tag) {
    return '$tag-Verteilung';
  }

  @override
  String get shareAddToLogPickerTitle => 'Eintrag auswählen';

  @override
  String get attachmentAddErrorDescription =>
      'Fehler beim Hinzufügen des Anhangs!';

  @override
  String get attachmentLoadFailed => 'Der Anhang konnte nicht geöffnet werden';

  @override
  String get attachmentNoAppToOpen =>
      'Keine App gefunden, um diesen Anhang zu öffnen';

  @override
  String get recorderDiscardTitle => 'Aufnahme verwerfen?';

  @override
  String get recorderDiscardDescription => 'Die Beschreibung wird verworfen.';

  @override
  String get recorderDiscardAction => 'Verwerfen';

  @override
  String get recorderPermissionDenied =>
      'Mikrophon-Berechtgung benötigt, um Audio aufzunehmen';

  @override
  String get recorderErrorDescription => 'Fehler beim Aufnehmen des Audios!';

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
