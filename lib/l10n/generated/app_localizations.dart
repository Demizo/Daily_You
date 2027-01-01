import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kmr.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_oc.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('be'),
    Locale('bg'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kmr'),
    Locale('ko'),
    Locale('lt'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('oc'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('ta'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily You'**
  String get appTitle;

  /// No description provided for @dailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Today!'**
  String get dailyReminderTitle;

  /// No description provided for @dailyReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'Take your daily log…'**
  String get dailyReminderDescription;

  /// No description provided for @actionTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get actionTakePhoto;

  /// No description provided for @actionTakeVideo.
  ///
  /// In en, this message translates to:
  /// **'Take video'**
  String get actionTakeVideo;

  /// No description provided for @actionRecordAudio.
  ///
  /// In en, this message translates to:
  /// **'Record audio'**
  String get actionRecordAudio;

  /// No description provided for @actionAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get actionAddImage;

  /// No description provided for @actionAddVideo.
  ///
  /// In en, this message translates to:
  /// **'Add video'**
  String get actionAddVideo;

  /// No description provided for @actionAddAudio.
  ///
  /// In en, this message translates to:
  /// **'Add audio'**
  String get actionAddAudio;

  /// No description provided for @actionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get actionToday;

  /// No description provided for @actionOtherDay.
  ///
  /// In en, this message translates to:
  /// **'Other day'**
  String get actionOtherDay;

  /// No description provided for @pageHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get pageHomeTitle;

  /// No description provided for @jumpToMonthTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump to month'**
  String get jumpToMonthTitle;

  /// No description provided for @jumpToLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump to log'**
  String get jumpToLogTitle;

  /// No description provided for @flashbacksTitle.
  ///
  /// In en, this message translates to:
  /// **'Flashbacks'**
  String get flashbacksTitle;

  /// No description provided for @settingsFlashbacksExcludeBadDays.
  ///
  /// In en, this message translates to:
  /// **'Exclude bad days'**
  String get settingsFlashbacksExcludeBadDays;

  /// No description provided for @flaskbacksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Flashbacks Yet…'**
  String get flaskbacksEmpty;

  /// No description provided for @flashbackGoodDay.
  ///
  /// In en, this message translates to:
  /// **'A Good Day'**
  String get flashbackGoodDay;

  /// No description provided for @flashbackRandomDay.
  ///
  /// In en, this message translates to:
  /// **'A Random Day'**
  String get flashbackRandomDay;

  /// No description provided for @flashbackWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} Week Ago} other{{count} Weeks Ago}}'**
  String flashbackWeek(num count);

  /// No description provided for @flashbackMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} Month Ago} other{{count} Months Ago}}'**
  String flashbackMonth(num count);

  /// No description provided for @flashbackYear.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} Year Ago} other{{count} Years Ago}}'**
  String flashbackYear(num count);

  /// No description provided for @flashbackOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'On This Day'**
  String get flashbackOnThisDay;

  /// No description provided for @pageGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get pageGalleryTitle;

  /// No description provided for @searchLogsHint.
  ///
  /// In en, this message translates to:
  /// **'Search Logs…'**
  String get searchLogsHint;

  /// No description provided for @logCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} log} other{{count} logs}}'**
  String logCount(num count);

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day} other{{count} days}}'**
  String dayCount(num count);

  /// No description provided for @wordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} word} other{{count} words}}'**
  String wordCount(num count);

  /// No description provided for @noLogs.
  ///
  /// In en, this message translates to:
  /// **'No Logs…'**
  String get noLogs;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No Results…'**
  String get noResults;

  /// No description provided for @sortDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sortDateTitle;

  /// No description provided for @sortOrderAscendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortOrderAscendingTitle;

  /// No description provided for @sortOrderDescendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sortOrderDescendingTitle;

  /// No description provided for @pageStatisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get pageStatisticsTitle;

  /// No description provided for @statisticsNotEnoughData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data…'**
  String get statisticsNotEnoughData;

  /// No description provided for @statisticsRangeOneMonth.
  ///
  /// In en, this message translates to:
  /// **'1 Month'**
  String get statisticsRangeOneMonth;

  /// No description provided for @statisticsRangeSixMonths.
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get statisticsRangeSixMonths;

  /// No description provided for @statisticsRangeOneYear.
  ///
  /// In en, this message translates to:
  /// **'1 Year'**
  String get statisticsRangeOneYear;

  /// No description provided for @statisticsRangeAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get statisticsRangeAllTime;

  /// No description provided for @chartSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'{tag} Summary'**
  String chartSummaryTitle(Object tag);

  /// No description provided for @chartByDayTitle.
  ///
  /// In en, this message translates to:
  /// **'{tag} By Day'**
  String chartByDayTitle(Object tag);

  /// No description provided for @chartOverTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'{tag} Over Time'**
  String chartOverTimeTitle(Object tag);

  /// No description provided for @chartInfluencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Influences {tag}'**
  String chartInfluencesTitle(Object tag);

  /// No description provided for @chartGroupingLabel.
  ///
  /// In en, this message translates to:
  /// **'Group by'**
  String get chartGroupingLabel;

  /// No description provided for @chartGroupingDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get chartGroupingDay;

  /// No description provided for @chartGroupingWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get chartGroupingWeek;

  /// No description provided for @chartGroupingMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get chartGroupingMonth;

  /// No description provided for @chartGroupingYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get chartGroupingYear;

  /// No description provided for @chartSmoothingLabel.
  ///
  /// In en, this message translates to:
  /// **'Smoothing'**
  String get chartSmoothingLabel;

  /// No description provided for @streakCurrent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Current Streak {count}}}'**
  String streakCurrent(num count);

  /// No description provided for @streakLongest.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Longest Streak {count}}}'**
  String streakLongest(num count);

  /// No description provided for @streakGreatDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Great Days {count}}}'**
  String streakGreatDays(num count);

  /// No description provided for @streakSinceBadDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Days Since a Bad Day {count}}}'**
  String streakSinceBadDay(num count);

  /// Label shown under a large streak length, which is not part of this string
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Day Streak}}'**
  String streakDayLabel(num count);

  /// Label shown under a large number of logs, which is not part of this string
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Log} other{Logs}}'**
  String statsLogsLabel(num count);

  /// Label shown next to or under a large number of words, which is not part of this string
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Word} other{Words}}'**
  String statsWordsLabel(num count);

  /// Label shown under a large number of days, which is not part of this string
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Day} other{Days}}'**
  String statsDaysLabel(num count);

  /// Label shown next to or under a large number giving the longest run of consecutive days, which is not part of this string
  ///
  /// In en, this message translates to:
  /// **'Longest Streak'**
  String get statsLongestStreakTitle;

  /// Title of the writing statistics tile and page
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get statsWritingTitle;

  /// Label for the average number of words in a log
  ///
  /// In en, this message translates to:
  /// **'Words per Log'**
  String get statsWordsPerLogTitle;

  /// Label for the average number of words written per day, summed across all logs on that day
  ///
  /// In en, this message translates to:
  /// **'Words per Day'**
  String get statsWordsPerDayTitle;

  /// Title of the tile showing the log with the most words
  ///
  /// In en, this message translates to:
  /// **'Longest Log'**
  String get statsLongestLogTitle;

  /// Title of the tile showing the weekday or weekdays with the most logs. The count is the number of weekdays tied for most logs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Most Active Day} other{Most Active Days}}'**
  String statsMostActiveTitle(int count);

  /// Number of days with a log out of the number of days in the selected time range, e.g. '12 of 30 Days'
  ///
  /// In en, this message translates to:
  /// **'{written} of {total, plural, one{{total} Day} other{{total} Days}}'**
  String statsDaysOfRange(int written, int total);

  /// Label shown under a large average value
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get statsAverageTitle;

  /// Label shown under a large number giving the highest recorded value of a tracker
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get statsHighestTitle;

  /// Label shown under a large number giving the lowest recorded value of a tracker
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get statsLowestTitle;

  /// No description provided for @statsDaysLoggedTitle.
  ///
  /// In en, this message translates to:
  /// **'Days Logged'**
  String get statsDaysLoggedTitle;

  /// Label shown after a percentage, e.g. '45% of Days'. The percentage is not part of this string
  ///
  /// In en, this message translates to:
  /// **'of Days'**
  String get statsOfDaysLabel;

  /// Label of the button for choosing which tiles appear on the statistics page
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get statsCustomizeTitle;

  /// No description provided for @errorExternalStorageAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t Access External Storage'**
  String get errorExternalStorageAccessTitle;

  /// No description provided for @errorExternalStorageAccessDescription.
  ///
  /// In en, this message translates to:
  /// **'If you are using network storage make sure the service is online and you have network access.\n\nOtherwise, the app may have lost permissions for the external folder. Go to settings, and reselect the external folder to grant access.\n\nWarning, changes will not be synced until you restore access to the external storage location!'**
  String get errorExternalStorageAccessDescription;

  /// No description provided for @errorExternalStorageAccessContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue With Local Database'**
  String get errorExternalStorageAccessContinue;

  /// No description provided for @databaseMigrationErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t Move Your Data'**
  String get databaseMigrationErrorTitle;

  /// No description provided for @databaseMigrationErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Your entries are safe but couldn\'t be moved to the app\'s storage.\n\nTry again, and report the issue if it keeps happening.'**
  String get databaseMigrationErrorDescription;

  /// No description provided for @databaseMigrationErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get databaseMigrationErrorRetry;

  /// No description provided for @databaseNewerErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get databaseNewerErrorTitle;

  /// No description provided for @databaseNewerErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Your data was saved by a newer version of Daily You. This version can\'t open it safely. Update the app to continue.'**
  String get databaseNewerErrorDescription;

  /// No description provided for @errorReport.
  ///
  /// In en, this message translates to:
  /// **'Report Issue'**
  String get errorReport;

  /// No description provided for @lastModified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get lastModified;

  /// No description provided for @writeSomethingHint.
  ///
  /// In en, this message translates to:
  /// **'Write something…'**
  String get writeSomethingHint;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'Title…'**
  String get titleHint;

  /// No description provided for @deleteLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Log'**
  String get deleteLogTitle;

  /// No description provided for @deleteLogDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this log?'**
  String get deleteLogDescription;

  /// No description provided for @deletePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Photo'**
  String get deletePhotoTitle;

  /// No description provided for @deletePhotoDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this photo?'**
  String get deletePhotoDescription;

  /// No description provided for @deleteAttachmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Attachment'**
  String get deleteAttachmentTitle;

  /// No description provided for @deleteAttachmentDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this attachment?'**
  String get deleteAttachmentDescription;

  /// No description provided for @largeAttachmentWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Large attachment'**
  String get largeAttachmentWarningTitle;

  /// No description provided for @largeAttachmentWarningDescription.
  ///
  /// In en, this message translates to:
  /// **'This attachment is large and will increase your backup size.'**
  String get largeAttachmentWarningDescription;

  /// No description provided for @dontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again'**
  String get dontShowAgain;

  /// No description provided for @pageSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get pageSettingsTitle;

  /// No description provided for @settingsAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeAmoled.
  ///
  /// In en, this message translates to:
  /// **'AMOLED'**
  String get themeAmoled;

  /// Appearance setting toggle that makes the background pure black whenever the dark theme is shown
  ///
  /// In en, this message translates to:
  /// **'Pure black dark mode'**
  String get settingsPureBlack;

  /// No description provided for @settingsFirstDayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'First Day Of Week'**
  String get settingsFirstDayOfWeek;

  /// No description provided for @settingsCalendarSystem.
  ///
  /// In en, this message translates to:
  /// **'Calendar System'**
  String get settingsCalendarSystem;

  /// No description provided for @calendarSystemGregorian.
  ///
  /// In en, this message translates to:
  /// **'Gregorian'**
  String get calendarSystemGregorian;

  /// No description provided for @calendarSystemJalali.
  ///
  /// In en, this message translates to:
  /// **'Jalali'**
  String get calendarSystemJalali;

  /// No description provided for @settingsUseSystemAccentColor.
  ///
  /// In en, this message translates to:
  /// **'Use System Accent Color'**
  String get settingsUseSystemAccentColor;

  /// No description provided for @settingsCustomAccentColor.
  ///
  /// In en, this message translates to:
  /// **'Custom Accent Color'**
  String get settingsCustomAccentColor;

  /// Title of the appearance setting that selects the font used throughout the app
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get settingsFont;

  /// Label of the last row in the font dialog, which opens a file picker to add a font file to the list
  ///
  /// In en, this message translates to:
  /// **'Add font'**
  String get settingsAddFont;

  /// Message of the error dialog shown when the file picked as a font cannot be read or is not a font
  ///
  /// In en, this message translates to:
  /// **'This file could not be used as a font.'**
  String get settingsFontInvalid;

  /// No description provided for @settingsShowMarkdownToolbar.
  ///
  /// In en, this message translates to:
  /// **'Show Markdown Toolbar'**
  String get settingsShowMarkdownToolbar;

  /// No description provided for @settingsShowFlashbacks.
  ///
  /// In en, this message translates to:
  /// **'Show Flashbacks'**
  String get settingsShowFlashbacks;

  /// No description provided for @settingsChangeMoodIcons.
  ///
  /// In en, this message translates to:
  /// **'Change Mood Icons'**
  String get settingsChangeMoodIcons;

  /// No description provided for @moodIconPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter an icon'**
  String get moodIconPrompt;

  /// No description provided for @moodVeryUnpleasant.
  ///
  /// In en, this message translates to:
  /// **'Very Unpleasant'**
  String get moodVeryUnpleasant;

  /// No description provided for @moodUnpleasant.
  ///
  /// In en, this message translates to:
  /// **'Unpleasant'**
  String get moodUnpleasant;

  /// No description provided for @moodNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get moodNeutral;

  /// No description provided for @moodPleasant.
  ///
  /// In en, this message translates to:
  /// **'Pleasant'**
  String get moodPleasant;

  /// No description provided for @moodVeryPleasant.
  ///
  /// In en, this message translates to:
  /// **'Very Pleasant'**
  String get moodVeryPleasant;

  /// No description provided for @settingsFlashbacksViewLayout.
  ///
  /// In en, this message translates to:
  /// **'Flashbacks View Layout'**
  String get settingsFlashbacksViewLayout;

  /// No description provided for @settingsGalleryViewLayout.
  ///
  /// In en, this message translates to:
  /// **'Gallery View Layout'**
  String get settingsGalleryViewLayout;

  /// No description provided for @settingsHideImagesInGallery.
  ///
  /// In en, this message translates to:
  /// **'Hide Images In Gallery'**
  String get settingsHideImagesInGallery;

  /// No description provided for @settingsHideImages.
  ///
  /// In en, this message translates to:
  /// **'Hide Images'**
  String get settingsHideImages;

  /// No description provided for @pageCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get pageCalendarTitle;

  /// No description provided for @viewLayoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get viewLayoutList;

  /// No description provided for @viewLayoutGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get viewLayoutGrid;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsDailyReminderOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Enable daily reminders to keep yourself consistent!'**
  String get settingsDailyReminderOnboarding;

  /// No description provided for @settingsNotificationsPermissionsPrompt.
  ///
  /// In en, this message translates to:
  /// **'The \'schedule alarms\' permission will be requested to send the reminder at a random moment or at your preferred time.'**
  String get settingsNotificationsPermissionsPrompt;

  /// No description provided for @settingsDailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminder'**
  String get settingsDailyReminderTitle;

  /// No description provided for @settingsOnThisDayDescription.
  ///
  /// In en, this message translates to:
  /// **'Revisit past memories'**
  String get settingsOnThisDayDescription;

  /// No description provided for @settingsDailyReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'A gentle reminder each day'**
  String get settingsDailyReminderDescription;

  /// No description provided for @settingsReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get settingsReminderTime;

  /// No description provided for @settingsFixedReminderTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Fixed Reminder Time'**
  String get settingsFixedReminderTimeTitle;

  /// No description provided for @settingsFixedReminderTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick a fixed time for the reminder'**
  String get settingsFixedReminderTimeDescription;

  /// Title of the dialog asking whether to allow exact alarms for reminders
  ///
  /// In en, this message translates to:
  /// **'Allow exact alarms?'**
  String get settingsExactAlarmsTitle;

  /// Body of the exact alarms dialog explaining that reminders may be delayed without the permission
  ///
  /// In en, this message translates to:
  /// **'Alarms may be delayed by several minutes unless you allow exact alarms.'**
  String get settingsExactAlarmsDescription;

  /// No description provided for @settingsAlwaysSendReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Always Send Reminder'**
  String get settingsAlwaysSendReminderTitle;

  /// No description provided for @settingsAlwaysSendReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'Send reminder even if a log was already started'**
  String get settingsAlwaysSendReminderDescription;

  /// No description provided for @settingsCustomizeNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize Notifications'**
  String get settingsCustomizeNotificationTitle;

  /// No description provided for @settingsTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get settingsTemplatesTitle;

  /// No description provided for @settingsDefaultTemplate.
  ///
  /// In en, this message translates to:
  /// **'Default Template'**
  String get settingsDefaultTemplate;

  /// No description provided for @manageTemplates.
  ///
  /// In en, this message translates to:
  /// **'Manage Templates'**
  String get manageTemplates;

  /// No description provided for @addTemplate.
  ///
  /// In en, this message translates to:
  /// **'Add a Template'**
  String get addTemplate;

  /// No description provided for @newTemplate.
  ///
  /// In en, this message translates to:
  /// **'New Template'**
  String get newTemplate;

  /// No description provided for @noTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noTemplateTitle;

  /// No description provided for @noTemplatesDescription.
  ///
  /// In en, this message translates to:
  /// **'No templates created yet…'**
  String get noTemplatesDescription;

  /// No description provided for @templateVariableTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get templateVariableTime;

  /// No description provided for @templateDefaultTimestampTitle.
  ///
  /// In en, this message translates to:
  /// **'Timestamp'**
  String get templateDefaultTimestampTitle;

  /// No description provided for @templateDefaultTimestampBody.
  ///
  /// In en, this message translates to:
  /// **'{date} - {time}:'**
  String templateDefaultTimestampBody(Object date, Object time);

  /// No description provided for @templateDefaultSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Day Summary'**
  String get templateDefaultSummaryTitle;

  /// No description provided for @templateDefaultSummaryBody.
  ///
  /// In en, this message translates to:
  /// **'### Summary\n- \n\n### Quote\n> '**
  String get templateDefaultSummaryBody;

  /// No description provided for @templateDefaultReflectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get templateDefaultReflectionTitle;

  /// No description provided for @templateDefaultReflectionBody.
  ///
  /// In en, this message translates to:
  /// **'### What did you enjoy about today?\n- \n\n### What are you thankful for?\n- \n\n### What are you looking forward to?\n- '**
  String get templateDefaultReflectionBody;

  /// No description provided for @settingsTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get settingsTagsTitle;

  /// No description provided for @manageTags.
  ///
  /// In en, this message translates to:
  /// **'Manage Tags'**
  String get manageTags;

  /// No description provided for @tagTypeLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get tagTypeLabelTitle;

  /// No description provided for @tagTypeTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Tracker'**
  String get tagTypeTrackerTitle;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameHint;

  /// No description provided for @tagColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get tagColorLabel;

  /// No description provided for @iconPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Icon'**
  String get iconPickerTitle;

  /// No description provided for @iconPickerIconsTab.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get iconPickerIconsTab;

  /// No description provided for @iconPickerCustomTab.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get iconPickerCustomTab;

  /// No description provided for @iconPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search icons…'**
  String get iconPickerSearchHint;

  /// No description provided for @colorPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Color'**
  String get colorPickerTitle;

  /// No description provided for @colorPickerPaletteTab.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get colorPickerPaletteTab;

  /// No description provided for @iconGroupMoodPeople.
  ///
  /// In en, this message translates to:
  /// **'Mood & People'**
  String get iconGroupMoodPeople;

  /// No description provided for @iconGroupHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get iconGroupHealth;

  /// No description provided for @iconGroupWorkFinance.
  ///
  /// In en, this message translates to:
  /// **'Work & Finance'**
  String get iconGroupWorkFinance;

  /// No description provided for @iconGroupHabitsGoals.
  ///
  /// In en, this message translates to:
  /// **'Habits & Goals'**
  String get iconGroupHabitsGoals;

  /// No description provided for @iconGroupNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get iconGroupNature;

  /// No description provided for @iconGroupFoodDrink.
  ///
  /// In en, this message translates to:
  /// **'Food & Drink'**
  String get iconGroupFoodDrink;

  /// No description provided for @iconGroupHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get iconGroupHome;

  /// No description provided for @iconGroupTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get iconGroupTravel;

  /// No description provided for @iconGroupSymbols.
  ///
  /// In en, this message translates to:
  /// **'Symbols'**
  String get iconGroupSymbols;

  /// No description provided for @tagCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get tagCategoryLabel;

  /// No description provided for @tagLabel.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get tagLabel;

  /// No description provided for @tagCategoryUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get tagCategoryUncategorized;

  /// No description provided for @newCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'New Category'**
  String get newCategoryTitle;

  /// No description provided for @shareButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButtonLabel;

  /// No description provided for @importErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to import file!'**
  String get importErrorDescription;

  /// No description provided for @exportErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to export file!'**
  String get exportErrorDescription;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteTitle;

  /// No description provided for @deleteTagMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?{count, plural, =0{} =1{ It is used in 1 log.} other{ It is used in {count} logs.}}'**
  String deleteTagMessage(num count, Object name);

  /// No description provided for @deleteCategoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?{count, plural, =0{} =1{ Its 1 tag will also be deleted.} other{ Its {count} tags will also be deleted.}}'**
  String deleteCategoryMessage(num count, Object name);

  /// No description provided for @deleteTemplateMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String deleteTemplateMessage(Object name);

  /// No description provided for @filterTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterTagsTitle;

  /// No description provided for @tagFilterModeAny.
  ///
  /// In en, this message translates to:
  /// **'Any Tag'**
  String get tagFilterModeAny;

  /// No description provided for @tagFilterModeAll.
  ///
  /// In en, this message translates to:
  /// **'All Tags'**
  String get tagFilterModeAll;

  /// No description provided for @clearAllFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAllFilters;

  /// No description provided for @noTagsFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'No Tags'**
  String get noTagsFilterLabel;

  /// Label of the button that resets a single filter
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearFilter;

  /// Label of the button that applies the filters and shows the matching logs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Show {count} log} other{Show {count} logs}}'**
  String showLogsCount(num count);

  /// Label of the filter button for choosing attachment types
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get filterPillAttachments;

  /// Label of the filter button for searching logs by keywords
  ///
  /// In en, this message translates to:
  /// **'Keywords'**
  String get filterPillKeywords;

  /// Filter option for logs that have no mood
  ///
  /// In en, this message translates to:
  /// **'No Mood'**
  String get noMoodFilterLabel;

  /// Filter option for logs that have no attachments
  ///
  /// In en, this message translates to:
  /// **'No Attachments'**
  String get noAttachmentsFilterLabel;

  /// Filter option for logs that have no text
  ///
  /// In en, this message translates to:
  /// **'No Text'**
  String get noTextFilterLabel;

  /// Number of logs that match only some of the active filters
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} partial match} other{{count} partial matches}}'**
  String partialMatchCount(num count);

  /// Number of tags selected in the tag filter
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} tag} other{{count} tags}}'**
  String tagCount(num count);

  /// Date filter option covering the most recent months
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Last month} other{Last {count} months}}'**
  String dateFilterLastMonths(num count);

  /// Date filter option for choosing a custom start and end date
  ///
  /// In en, this message translates to:
  /// **'Custom range'**
  String get dateFilterCustomRange;

  /// Hint text of the field for adding a keyword to the filter
  ///
  /// In en, this message translates to:
  /// **'Add a keyword…'**
  String get keywordFilterHint;

  /// Option to only match logs containing every keyword
  ///
  /// In en, this message translates to:
  /// **'All keywords'**
  String get keywordFilterMatchAll;

  /// Option to match logs containing at least one keyword
  ///
  /// In en, this message translates to:
  /// **'Any keyword'**
  String get keywordFilterMatchAny;

  /// Option to make keyword matching case sensitive
  ///
  /// In en, this message translates to:
  /// **'Match case'**
  String get keywordFilterMatchCase;

  /// Number of keywords in the keyword filter
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} keyword} other{{count} keywords}}'**
  String keywordCount(num count);

  /// Selected date range shown on the date filter
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String dateFilterRange(String start, String end);

  /// No description provided for @addTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Tags'**
  String get addTagsTitle;

  /// No description provided for @addTagsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tags…'**
  String get addTagsSearchHint;

  /// No description provided for @tagPickerSortManualLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual order'**
  String get tagPickerSortManualLabel;

  /// No description provided for @tagPickerSortUsageLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by usage'**
  String get tagPickerSortUsageLabel;

  /// No description provided for @tagFavoriteName.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get tagFavoriteName;

  /// No description provided for @tagEnergyName.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get tagEnergyName;

  /// No description provided for @tagCategoryPeopleName.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get tagCategoryPeopleName;

  /// No description provided for @tagCategoryActivitiesName.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get tagCategoryActivitiesName;

  /// No description provided for @tagExerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get tagExerciseName;

  /// No description provided for @tagSocializingName.
  ///
  /// In en, this message translates to:
  /// **'Socializing'**
  String get tagSocializingName;

  /// No description provided for @tagHobbyName.
  ///
  /// In en, this message translates to:
  /// **'Hobby'**
  String get tagHobbyName;

  /// No description provided for @tagEntertainmentName.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get tagEntertainmentName;

  /// No description provided for @tagDiningName.
  ///
  /// In en, this message translates to:
  /// **'Dining'**
  String get tagDiningName;

  /// No description provided for @tagChoresName.
  ///
  /// In en, this message translates to:
  /// **'Chores'**
  String get tagChoresName;

  /// No description provided for @tagCategoryEmotionsName.
  ///
  /// In en, this message translates to:
  /// **'Emotions'**
  String get tagCategoryEmotionsName;

  /// No description provided for @tagExcitedName.
  ///
  /// In en, this message translates to:
  /// **'Excited'**
  String get tagExcitedName;

  /// No description provided for @tagGratefulName.
  ///
  /// In en, this message translates to:
  /// **'Grateful'**
  String get tagGratefulName;

  /// No description provided for @tagCalmName.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get tagCalmName;

  /// No description provided for @tagTiredName.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get tagTiredName;

  /// No description provided for @tagAnxiousName.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get tagAnxiousName;

  /// No description provided for @tagAnnoyedName.
  ///
  /// In en, this message translates to:
  /// **'Annoyed'**
  String get tagAnnoyedName;

  /// No description provided for @welcomeLogBodyText.
  ///
  /// In en, this message translates to:
  /// **'## Welcome to Daily You\n\n> Every day is worth remembering, capture it!\n\n**Daily You** is free, [open source](https://github.com/Demizo/Daily_You), and community supported. Built around the belief that your diary should be yours, not a product:\n\n- No ads\n- No locked features\n- No tracking or data collection\n\nWhether you\'re journaling, reflecting, or just noting what made you smile, **Daily You** gives you a private space that\'s _truly your own_.'**
  String get welcomeLogBodyText;

  /// No description provided for @settingsStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage & Sync'**
  String get settingsStorageTitle;

  /// No description provided for @settingsImageQuality.
  ///
  /// In en, this message translates to:
  /// **'Image Quality'**
  String get settingsImageQuality;

  /// No description provided for @settingsMediaQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Media Quality'**
  String get settingsMediaQualityTitle;

  /// No description provided for @imageQualityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get imageQualityHigh;

  /// No description provided for @imageQualityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get imageQualityMedium;

  /// No description provided for @imageQualityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get imageQualityLow;

  /// No description provided for @imageQualityNoCompression.
  ///
  /// In en, this message translates to:
  /// **'No Compression'**
  String get imageQualityNoCompression;

  /// No description provided for @settingsStorageUsage.
  ///
  /// In en, this message translates to:
  /// **'Storage Usage'**
  String get settingsStorageUsage;

  /// No description provided for @settingsLogFolder.
  ///
  /// In en, this message translates to:
  /// **'Log Folder'**
  String get settingsLogFolder;

  /// No description provided for @settingsImageFolder.
  ///
  /// In en, this message translates to:
  /// **'Image Folder'**
  String get settingsImageFolder;

  /// No description provided for @settingsExternalSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync with External Location'**
  String get settingsExternalSyncTitle;

  /// No description provided for @chooseFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder'**
  String get chooseFolderHint;

  /// No description provided for @warningTitle.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warningTitle;

  /// No description provided for @logFolderWarningDescription.
  ///
  /// In en, this message translates to:
  /// **'The selected folder already contains a \'daily_you.db\' file, it will be used to overwrite your existing logs!'**
  String get logFolderWarningDescription;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @logFolderErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to change log folder!'**
  String get logFolderErrorDescription;

  /// No description provided for @imageFolderErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to change image folder!'**
  String get imageFolderErrorDescription;

  /// No description provided for @syncErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to sync with the external location!'**
  String get syncErrorDescription;

  /// No description provided for @backupErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to create backup!'**
  String get backupErrorDescription;

  /// No description provided for @restoreErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore backup!'**
  String get restoreErrorDescription;

  /// No description provided for @settingsBackupRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get settingsBackupRestoreTitle;

  /// No description provided for @settingsBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// No description provided for @settingsRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get settingsRestore;

  /// No description provided for @settingsRestorePromptDescription.
  ///
  /// In en, this message translates to:
  /// **'Restoring a backup will overwrite your existing data!'**
  String get settingsRestorePromptDescription;

  /// No description provided for @settingsBackupPasswordProtect.
  ///
  /// In en, this message translates to:
  /// **'Password Protect Backups'**
  String get settingsBackupPasswordProtect;

  /// No description provided for @backupEncryptedTitle.
  ///
  /// In en, this message translates to:
  /// **'Encrypted Backup'**
  String get backupEncryptedTitle;

  /// No description provided for @backupEncryptedContent.
  ///
  /// In en, this message translates to:
  /// **'This backup is password protected.'**
  String get backupEncryptedContent;

  /// No description provided for @settingsAutoBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic Backups'**
  String get settingsAutoBackup;

  /// No description provided for @settingsAutoBackupLocation.
  ///
  /// In en, this message translates to:
  /// **'Backup Location'**
  String get settingsAutoBackupLocation;

  /// No description provided for @settingsAutoBackupInterval.
  ///
  /// In en, this message translates to:
  /// **'Backup Interval'**
  String get settingsAutoBackupInterval;

  /// No description provided for @settingsAutoBackupIntervalDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get settingsAutoBackupIntervalDaily;

  /// No description provided for @settingsAutoBackupIntervalWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get settingsAutoBackupIntervalWeekly;

  /// No description provided for @settingsAutoBackupIntervalMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get settingsAutoBackupIntervalMonthly;

  /// No description provided for @settingsAutoBackupMaxCount.
  ///
  /// In en, this message translates to:
  /// **'Backups To Keep'**
  String get settingsAutoBackupMaxCount;

  /// No description provided for @settingsAutoBackupRequireCharging.
  ///
  /// In en, this message translates to:
  /// **'Only While Charging'**
  String get settingsAutoBackupRequireCharging;

  /// No description provided for @settingsBackupLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup {time}'**
  String settingsBackupLast(Object time);

  /// No description provided for @settingsBackupNever.
  ///
  /// In en, this message translates to:
  /// **'Never backed up'**
  String get settingsBackupNever;

  /// No description provided for @settingsAutoBackupNext.
  ///
  /// In en, this message translates to:
  /// **'Next backup {time}'**
  String settingsAutoBackupNext(Object time);

  /// No description provided for @settingsAutoBackupKeepAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get settingsAutoBackupKeepAll;

  /// No description provided for @autoBackupFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup Failed'**
  String get autoBackupFailedTitle;

  /// No description provided for @tranferStatus.
  ///
  /// In en, this message translates to:
  /// **'Transferring… {percent}%'**
  String tranferStatus(Object percent);

  /// No description provided for @creatingBackupStatus.
  ///
  /// In en, this message translates to:
  /// **'Creating Backup… {percent}%'**
  String creatingBackupStatus(Object percent);

  /// No description provided for @restoringBackupStatus.
  ///
  /// In en, this message translates to:
  /// **'Restoring Backup… {percent}%'**
  String restoringBackupStatus(Object percent);

  /// No description provided for @encryptingBackupStatus.
  ///
  /// In en, this message translates to:
  /// **'Encrypting Backup… {percent}%'**
  String encryptingBackupStatus(Object percent);

  /// No description provided for @decryptingBackupStatus.
  ///
  /// In en, this message translates to:
  /// **'Decrypting Backup… {percent}%'**
  String decryptingBackupStatus(Object percent);

  /// No description provided for @cleanUpStatus.
  ///
  /// In en, this message translates to:
  /// **'Cleaning Up…'**
  String get cleanUpStatus;

  /// No description provided for @migratingImagesStatus.
  ///
  /// In en, this message translates to:
  /// **'Migrating photos… {current}/{total}'**
  String migratingImagesStatus(Object current, Object total);

  /// No description provided for @settingsExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get settingsExport;

  /// No description provided for @settingsExportToAnotherFormat.
  ///
  /// In en, this message translates to:
  /// **'Export To Another Format'**
  String get settingsExportToAnotherFormat;

  /// No description provided for @settingsExportFormatDescription.
  ///
  /// In en, this message translates to:
  /// **'This should not be used as a backup!'**
  String get settingsExportFormatDescription;

  /// No description provided for @exportLogs.
  ///
  /// In en, this message translates to:
  /// **'Export Logs'**
  String get exportLogs;

  /// No description provided for @exportImages.
  ///
  /// In en, this message translates to:
  /// **'Export Images'**
  String get exportImages;

  /// No description provided for @exportIncludeTitle.
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get exportIncludeTitle;

  /// No description provided for @settingsImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get settingsImport;

  /// No description provided for @settingsImportFromAnotherApp.
  ///
  /// In en, this message translates to:
  /// **'Import From Another App'**
  String get settingsImportFromAnotherApp;

  /// No description provided for @settingsTranslateCallToAction.
  ///
  /// In en, this message translates to:
  /// **'Everyone should have access to a journal!'**
  String get settingsTranslateCallToAction;

  /// No description provided for @settingsHelpTranslate.
  ///
  /// In en, this message translates to:
  /// **'Help Translate'**
  String get settingsHelpTranslate;

  /// No description provided for @importLogs.
  ///
  /// In en, this message translates to:
  /// **'Import Logs'**
  String get importLogs;

  /// No description provided for @importImages.
  ///
  /// In en, this message translates to:
  /// **'Import Images'**
  String get importImages;

  /// No description provided for @logFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Format'**
  String get logFormatTitle;

  /// No description provided for @logFormatDescription.
  ///
  /// In en, this message translates to:
  /// **'Another app\'s format may not support all features. Please report any issues since third party formats may change at any time. This will not impact existing logs!'**
  String get logFormatDescription;

  /// No description provided for @formatDailyYouJson.
  ///
  /// In en, this message translates to:
  /// **'Daily You (JSON)'**
  String get formatDailyYouJson;

  /// No description provided for @formatDaybook.
  ///
  /// In en, this message translates to:
  /// **'Daybook'**
  String get formatDaybook;

  /// No description provided for @formatDaylio.
  ///
  /// In en, this message translates to:
  /// **'Daylio'**
  String get formatDaylio;

  /// No description provided for @formatDayOne.
  ///
  /// In en, this message translates to:
  /// **'Day One'**
  String get formatDayOne;

  /// No description provided for @formatDiarium.
  ///
  /// In en, this message translates to:
  /// **'Diarium'**
  String get formatDiarium;

  /// No description provided for @formatDiaro.
  ///
  /// In en, this message translates to:
  /// **'Diaro'**
  String get formatDiaro;

  /// No description provided for @formatMyBrain.
  ///
  /// In en, this message translates to:
  /// **'My Brain'**
  String get formatMyBrain;

  /// No description provided for @formatOneShot.
  ///
  /// In en, this message translates to:
  /// **'OneShot'**
  String get formatOneShot;

  /// No description provided for @formatPixels.
  ///
  /// In en, this message translates to:
  /// **'Pixels'**
  String get formatPixels;

  /// No description provided for @formatMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Markdown'**
  String get formatMarkdown;

  /// No description provided for @formatCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get formatCsv;

  /// No description provided for @formatJson.
  ///
  /// In en, this message translates to:
  /// **'JSON'**
  String get formatJson;

  /// No description provided for @settingsDeleteAllLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All Logs'**
  String get settingsDeleteAllLogsTitle;

  /// No description provided for @settingsDeleteAllLogsDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete all of your logs?'**
  String get settingsDeleteAllLogsDescription;

  /// No description provided for @settingsDeleteAllLogsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter \'{prompt}\' to confirm. This cannot be undone!'**
  String settingsDeleteAllLogsPrompt(Object prompt);

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsAppLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get settingsAppLanguageTitle;

  /// No description provided for @settingsOverrideAppLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Override App Language'**
  String get settingsOverrideAppLanguageTitle;

  /// No description provided for @settingsSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecurityTitle;

  /// No description provided for @settingsSecurityRequirePassword.
  ///
  /// In en, this message translates to:
  /// **'Require Password'**
  String get settingsSecurityRequirePassword;

  /// No description provided for @settingsSecurityEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get settingsSecurityEnterPassword;

  /// No description provided for @settingsSecuritySetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get settingsSecuritySetPassword;

  /// No description provided for @settingsSecurityChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get settingsSecurityChangePassword;

  /// No description provided for @settingsSecurityPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsSecurityPassword;

  /// No description provided for @settingsSecurityConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get settingsSecurityConfirmPassword;

  /// No description provided for @settingsSecurityOldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get settingsSecurityOldPassword;

  /// No description provided for @settingsSecurityIncorrectPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Password'**
  String get settingsSecurityIncorrectPassword;

  /// No description provided for @settingsSecurityPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get settingsSecurityPasswordsDoNotMatch;

  /// Warning shown above the password fields when setting a password, explaining that a forgotten password locks the user out
  ///
  /// In en, this message translates to:
  /// **'If you forget it, you won\'t be able to open Daily You.'**
  String get settingsSecurityPasswordWarning;

  /// No description provided for @requiredPrompt.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredPrompt;

  /// No description provided for @settingsSecurityBiometricUnlock.
  ///
  /// In en, this message translates to:
  /// **'Biometric Unlock'**
  String get settingsSecurityBiometricUnlock;

  /// No description provided for @unlockAppPrompt.
  ///
  /// In en, this message translates to:
  /// **'Unlock the app'**
  String get unlockAppPrompt;

  /// No description provided for @settingsAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutTitle;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get settingsLicense;

  /// No description provided for @licenseGPLv3.
  ///
  /// In en, this message translates to:
  /// **'GPL-3.0'**
  String get licenseGPLv3;

  /// No description provided for @settingsSourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source Code'**
  String get settingsSourceCode;

  /// No description provided for @settingsOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settingsOpenSourceLicenses;

  /// No description provided for @settingsMadeWithLove.
  ///
  /// In en, this message translates to:
  /// **'Made with ❤️'**
  String get settingsMadeWithLove;

  /// No description provided for @settingsConsiderSupporting.
  ///
  /// In en, this message translates to:
  /// **'consider supporting'**
  String get settingsConsiderSupporting;

  /// No description provided for @supportBannerOpenSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily You is open-source'**
  String get supportBannerOpenSourceTitle;

  /// No description provided for @supportBannerFeedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Share your feedback'**
  String get supportBannerFeedbackPrompt;

  /// No description provided for @imagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get imagesTitle;

  /// No description provided for @audioTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audioTitle;

  /// No description provided for @videoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get videoTitle;

  /// No description provided for @tagMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get tagMoodTitle;

  /// No description provided for @calendarTagDisplayLabel.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get calendarTagDisplayLabel;

  /// No description provided for @selectTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Tag'**
  String get selectTagTitle;

  /// No description provided for @labelPresentLabel.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get labelPresentLabel;

  /// No description provided for @labelAbsentLabel.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get labelAbsentLabel;

  /// No description provided for @labelCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage'**
  String get labelCoverageLabel;

  /// No description provided for @chartDistributionTitle.
  ///
  /// In en, this message translates to:
  /// **'{tag} Distribution'**
  String chartDistributionTitle(Object tag);

  /// No description provided for @shareAddToLogPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a log'**
  String get shareAddToLogPickerTitle;

  /// No description provided for @attachmentAddErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to add attachment!'**
  String get attachmentAddErrorDescription;

  /// No description provided for @attachmentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this attachment'**
  String get attachmentLoadFailed;

  /// No description provided for @attachmentNoAppToOpen.
  ///
  /// In en, this message translates to:
  /// **'No app can open this attachment'**
  String get attachmentNoAppToOpen;

  /// No description provided for @recorderDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard recording?'**
  String get recorderDiscardTitle;

  /// No description provided for @recorderDiscardDescription.
  ///
  /// In en, this message translates to:
  /// **'This recording will be deleted.'**
  String get recorderDiscardDescription;

  /// No description provided for @recorderDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get recorderDiscardAction;

  /// No description provided for @recorderPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required to record audio'**
  String get recorderPermissionDenied;

  /// No description provided for @recorderErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to record audio!'**
  String get recorderErrorDescription;

  /// Label of the action that selects every log in the gallery
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get gallerySelectAll;

  /// Label of the action that starts selecting logs in the gallery
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get gallerySelectAction;

  /// Label of the action that opens a log from the gallery
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get galleryOpenAction;

  /// Confirmation message shown before deleting the selected logs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete {count} log? Its attachments are removed with it.} other{Delete {count} logs? Their attachments are removed with them.}}'**
  String deleteLogsMessage(num count);

  /// Label of the action that creates a new log
  ///
  /// In en, this message translates to:
  /// **'New Log'**
  String get newLogAction;

  /// Title of the dialog for removing tags from the selected logs
  ///
  /// In en, this message translates to:
  /// **'Remove Tags'**
  String get removeTagsTitle;

  /// Title of the dialog confirming whether to discard unsaved changes
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// Body of the discard changes dialog
  ///
  /// In en, this message translates to:
  /// **'Your changes will be lost.'**
  String get discardChangesDescription;

  /// Label of the button that applies the chosen changes
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyButtonLabel;

  /// Confirmation message shown before adding tags to the selected logs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Add the chosen tags to {count} log?} other{Add the chosen tags to {count} logs?}}'**
  String addTagsConfirmMessage(num count);

  /// Confirmation message shown before removing tags from the selected logs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Remove the chosen tags from {count} log?} other{Remove the chosen tags from {count} logs?}}'**
  String removeTagsConfirmMessage(num count);

  /// Question asking whether logs that only partially match the search text should also be selected
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Also select {count} partial match?} other{Also select {count} partial matches?}}'**
  String selectPartialMatchesMessage(num count);

  /// Button choosing to select only logs that match the exact text
  ///
  /// In en, this message translates to:
  /// **'Exact only'**
  String get selectExactMatchesOnly;

  /// Button choosing to also select logs that partially match the text
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get selectIncludingPartialMatches;

  /// Label of the button that skips the rest of the onboarding flow
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// Label of the button that moves to the next onboarding step
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// Label of the button on the last onboarding step that finishes onboarding and opens the app
  ///
  /// In en, this message translates to:
  /// **'Start journaling'**
  String get onboardingFinish;

  /// Title of the onboarding step offering to import logs from another app
  ///
  /// In en, this message translates to:
  /// **'Coming from another app?'**
  String get onboardingImportTitle;

  /// Description under the title of the onboarding import step
  ///
  /// In en, this message translates to:
  /// **'Bring your existing logs, or start fresh.'**
  String get onboardingImportDescription;

  /// Description under the title of the onboarding storage step, noting the choices can be changed later in settings
  ///
  /// In en, this message translates to:
  /// **'You can change these later in Settings.'**
  String get onboardingStorageNote;

  /// Title of the first onboarding step
  ///
  /// In en, this message translates to:
  /// **'Welcome to Daily You'**
  String get onboardingWelcomeTitle;

  /// Description under the title of the first onboarding step
  ///
  /// In en, this message translates to:
  /// **'Every day is worth remembering.'**
  String get onboardingWelcomeDescription;

  /// Title of the onboarding step for turning on daily reminders
  ///
  /// In en, this message translates to:
  /// **'Make it a habit'**
  String get onboardingRemindersTitle;

  /// Title of the onboarding step for password, sync, and backup options
  ///
  /// In en, this message translates to:
  /// **'Keep your logs safe'**
  String get onboardingStorageTitle;

  /// Label of the button that restores logs from a backup during onboarding
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup'**
  String get onboardingRestore;

  /// Label of the button that opens the mood editor
  ///
  /// In en, this message translates to:
  /// **'Customize moods'**
  String get onboardingMoodsCustomize;

  /// Description under the title of the onboarding reminders step
  ///
  /// In en, this message translates to:
  /// **'Set random or scheduled reminders to capture your day.'**
  String get onboardingRemindersDescription;

  /// Title of the dialog shown when a permission is denied
  ///
  /// In en, this message translates to:
  /// **'Permission needed'**
  String get permissionDeniedTitle;

  /// Shown when turning on automatic backups without the notification permission
  ///
  /// In en, this message translates to:
  /// **'Automatic backups need the notification permission so they can run in the background.'**
  String get settingsAutoBackupNotificationsRequired;

  /// Shown when turning on reminders without the notification permission
  ///
  /// In en, this message translates to:
  /// **'Reminders need the notification permission.'**
  String get settingsRemindersNotificationsRequired;

  /// Shown when choosing a sync folder without the storage permission
  ///
  /// In en, this message translates to:
  /// **'Choosing a folder needs the storage permission.'**
  String get storagePermissionDenied;

  /// Title of the statistics tile that colors every day of a year by its mood
  ///
  /// In en, this message translates to:
  /// **'Year in Pixels'**
  String get statsYearInPixelsTitle;

  /// Title of the settings page that manages third-party plugins
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get settingsPluginsTitle;

  /// No description provided for @pluginsDescription.
  ///
  /// In en, this message translates to:
  /// **'Plugins add more formats to import from and export to. They can\'t connect to the internet.'**
  String get pluginsDescription;

  /// Button that lets the user choose a plugin file to install
  ///
  /// In en, this message translates to:
  /// **'Install Plugin'**
  String get pluginInstall;

  /// No description provided for @pluginInstallErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Failed to install plugin!'**
  String get pluginInstallErrorDescription;

  /// No description provided for @pluginInstallWarning.
  ///
  /// In en, this message translates to:
  /// **'Only install plugins you trust. An import plugin can read the file you choose, and an export plugin can read the logs you export.'**
  String get pluginInstallWarning;

  /// Button that confirms installing the plugin shown in the dialog
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get pluginInstallConfirm;

  /// No description provided for @pluginRemoveDescription.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove {name}?'**
  String pluginRemoveDescription(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'be',
        'bg',
        'ca',
        'cs',
        'da',
        'de',
        'en',
        'es',
        'fa',
        'fi',
        'fr',
        'he',
        'hi',
        'id',
        'it',
        'ja',
        'kmr',
        'ko',
        'lt',
        'ms',
        'nb',
        'nl',
        'oc',
        'pl',
        'pt',
        'ro',
        'ru',
        'sv',
        'ta',
        'tr',
        'uk',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kmr':
      return AppLocalizationsKmr();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'oc':
      return AppLocalizationsOc();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
