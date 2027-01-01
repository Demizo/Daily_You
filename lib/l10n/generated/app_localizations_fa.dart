// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'امروز را ثبت کن!';

  @override
  String get dailyReminderDescription => 'گزارش روزانه ات رو ثبت کن…';

  @override
  String get actionTakePhoto => 'عکس بگیر';

  @override
  String get actionTakeVideo => 'ویدیو بگیر';

  @override
  String get actionRecordAudio => 'ظبط صدا';

  @override
  String get actionAddImage => 'افزودن تصویر';

  @override
  String get actionAddVideo => 'افزودن ویدیو';

  @override
  String get actionAddAudio => 'افزودن صدا';

  @override
  String get actionToday => 'امروز';

  @override
  String get actionOtherDay => 'روز دیگر';

  @override
  String get pageHomeTitle => 'خانه';

  @override
  String get jumpToMonthTitle => 'پرش به ماه';

  @override
  String get jumpToLogTitle => 'پرش به تاریخچه';

  @override
  String get flashbacksTitle => 'فلش بک';

  @override
  String get settingsFlashbacksExcludeBadDays => 'مستثنی کردن روزهای بد';

  @override
  String get flaskbacksEmpty => 'هیچ فلش بکی وجود ندارد…';

  @override
  String get flashbackGoodDay => 'یک روز خوب';

  @override
  String get flashbackRandomDay => 'یک روز تصادفی';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هفته قبل',
      one: '$count هفته قبل',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ماه قبل',
      one: '$count ماه قبل',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سال قبل',
      one: '$count سال قبل',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'در این روز';

  @override
  String get pageGalleryTitle => 'گالری';

  @override
  String get searchLogsHint => 'تاریخچه جستجوها…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گزارش ها',
      one: '$count گزارش',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز ها',
      one: '$count روز',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کلمات',
      one: '$count کلمه',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'تاریخچه ای وجود ندارد…';

  @override
  String get noResults => 'بدون نتیجه…';

  @override
  String get sortDateTitle => 'تاریخ';

  @override
  String get sortOrderAscendingTitle => 'افزایشی';

  @override
  String get sortOrderDescendingTitle => 'کاهشی';

  @override
  String get pageStatisticsTitle => 'آمارها';

  @override
  String get statisticsNotEnoughData => 'اطلاعات کافی نیست …';

  @override
  String get statisticsRangeOneMonth => '۱ ماه';

  @override
  String get statisticsRangeSixMonths => '۶ ماه';

  @override
  String get statisticsRangeOneYear => '۱ سال';

  @override
  String get statisticsRangeAllTime => 'کل بازه زمانی';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag خلاصه';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag براساس روز';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag در طول زمان';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return '$tagمتاثرها';
  }

  @override
  String get chartGroupingLabel => 'گروه‌بندی بر اساس';

  @override
  String get chartGroupingDay => 'روز';

  @override
  String get chartGroupingWeek => 'هفته';

  @override
  String get chartGroupingMonth => 'ماه';

  @override
  String get chartGroupingYear => 'سال';

  @override
  String get chartSmoothingLabel => 'ملایم کردن';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توالی کنونی $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'طولانی ترین پیوستگی $count',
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
      other: 'روز از اخرین روز بد $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    return '«برچسبی که زیر یک طول رگه یا خط بزرگ نمایش داده می‌شود، که بخشی از این رشته نیست.»';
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
      'امکان دسترسی به حافظه خارجی وجود ندارد';

  @override
  String get errorExternalStorageAccessDescription =>
      'اگر از فضای ذخیره‌سازی شبکه استفاده می‌کنید، مطمئن شوید سرویس آنلاین است و به شبکه دسترسی دارید.\n\nدر غیر این صورت، ممکن است اپلیکیشن مجوزهای مربوط به پوشهٔ خارجی ز دست داده باشد. به بخش تنظیمات بروید و پوشهٔ خارجی را دوباره انتخاب کنید تا دسترسی مجدد بدهید.\n\nهشدار: تا زمانی که دسترسی به محل ذخیره‌سازی خارجی را بازیابی نکنید، تغییرات همگام‌سازی نخواهند شد!';

  @override
  String get errorExternalStorageAccessContinue => 'ادامه با پایگاه داده محلی';

  @override
  String get databaseMigrationErrorTitle =>
      'نتوانستم داده‌های شما را منتقل کنم';

  @override
  String get databaseMigrationErrorDescription =>
      'ورودی‌های شما امن هستند اما امکان انتقال آنها به حافظه برنامه وجود ندارد.\n\nدوباره امتحان کنید و اگر مشکل ادامه داشت، آن را گزارش دهید.';

  @override
  String get databaseMigrationErrorRetry => 'تلاش دوباره';

  @override
  String get databaseNewerErrorTitle => 'Update Required';

  @override
  String get databaseNewerErrorDescription =>
      'Your data was saved by a newer version of Daily You. This version can\'t open it safely. Update the app to continue.';

  @override
  String get errorReport => 'گزارش مشکل';

  @override
  String get lastModified => 'تغییریافته';

  @override
  String get writeSomethingHint => 'چیزی بنویسید…';

  @override
  String get titleHint => 'عنوان…';

  @override
  String get deleteLogTitle => 'حذف تاریخچه';

  @override
  String get deleteLogDescription => 'ایا میخواهید این تاریچه را پاک کنید؟';

  @override
  String get deletePhotoTitle => 'حذف عکس';

  @override
  String get deletePhotoDescription => 'ایا میخواهید این عکس را حذف کنید؟';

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
  String get pageSettingsTitle => 'تنظیمات';

  @override
  String get settingsAppearanceTitle => 'ظاهر';

  @override
  String get settingsTheme => '‏تم';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeAmoled => 'امولد';

  @override
  String get settingsPureBlack => 'Pure black dark mode';

  @override
  String get settingsFirstDayOfWeek => 'روز اول هفته';

  @override
  String get settingsCalendarSystem => 'سیستم تقویم';

  @override
  String get calendarSystemGregorian => 'میلادی';

  @override
  String get calendarSystemJalali => 'شمسی (جلالی)';

  @override
  String get settingsUseSystemAccentColor => 'استفاده از رنگ بندی سیستم';

  @override
  String get settingsCustomAccentColor => 'شخصی سازی رنگ بندی';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar => 'Show Markdown Toolbar';

  @override
  String get settingsShowFlashbacks => 'نمایش فلش بک ها';

  @override
  String get settingsChangeMoodIcons => 'تغییر آیکن حس و حال';

  @override
  String get moodIconPrompt => 'یک آیکون وارد کنید';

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
  String get settingsGalleryViewLayout => 'سبک نمایش گالری';

  @override
  String get settingsHideImagesInGallery => 'پنهان کردن عکس های درون گالری';

  @override
  String get settingsHideImages => 'پنهان کردن عکس ها';

  @override
  String get pageCalendarTitle => 'تقویم';

  @override
  String get viewLayoutList => 'لیست';

  @override
  String get viewLayoutGrid => 'مشبک';

  @override
  String get settingsNotificationsTitle => 'نوتیفیکشن ها';

  @override
  String get settingsDailyReminderOnboarding =>
      'یاداوری روزانه را فعال کن تا همیشه منظم باشی!';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'مجوز «برنامه‌ریزی هشدارها» درخواست می‌شود تا یادآوری را در یک لحظهٔ تصادفی یا در زمان دلخواه شما ارسال کند.';

  @override
  String get settingsDailyReminderTitle => 'یادآوری روزانه';

  @override
  String get settingsOnThisDayDescription => 'مرور خاطرات گذشته';

  @override
  String get settingsDailyReminderDescription => 'یه یادآوری کوچولو روزانه';

  @override
  String get settingsReminderTime => 'زمان یادآوری';

  @override
  String get settingsFixedReminderTimeTitle => 'زمان یادآوری ثابت';

  @override
  String get settingsFixedReminderTimeDescription =>
      'یک زمان ثابت برای یادآوری انتخاب کنید';

  @override
  String get settingsExactAlarmsTitle => 'Allow exact alarms?';

  @override
  String get settingsExactAlarmsDescription =>
      'Alarms may be delayed by several minutes unless you allow exact alarms.';

  @override
  String get settingsAlwaysSendReminderTitle => 'همیشه یادآور ارسال شود';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'یادآوری را بفرست، حتی اگر قبلاً یک لاگ شروع شده باشد';

  @override
  String get settingsCustomizeNotificationTitle => 'سفارشی سازی اعلان ها';

  @override
  String get settingsTemplatesTitle => '‎الگوها';

  @override
  String get settingsDefaultTemplate => 'الگوی پیشفرض';

  @override
  String get manageTemplates => 'مدیریت الگوها';

  @override
  String get addTemplate => 'افزودن یک الگو';

  @override
  String get newTemplate => 'New Template';

  @override
  String get noTemplateTitle => 'هیچ';

  @override
  String get noTemplatesDescription => 'هیچ الگویی هنوز ایجاد نشده است…';

  @override
  String get templateVariableTime => 'زمان';

  @override
  String get templateDefaultTimestampTitle => 'زمان ثبت';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => 'خلاصه روز';

  @override
  String get templateDefaultSummaryBody => '### خلاصه\n- \n\n### نقل‌قول\n> ';

  @override
  String get templateDefaultReflectionTitle => 'بازتاب';

  @override
  String get templateDefaultReflectionBody =>
      '### چه چیزی امروز لذت بخش بود؟\n- \n\n### بابت چه چیزی شکرگزارید؟\n- \n\n### منتظر چه چیزی هستید؟\n- ';

  @override
  String get settingsTagsTitle => 'برچسب‌ها';

  @override
  String get manageTags => 'مدیریت برچسب‌ها';

  @override
  String get tagTypeLabelTitle => 'Label';

  @override
  String get tagTypeTrackerTitle => 'Tracker';

  @override
  String get nameHint => 'نام';

  @override
  String get tagColorLabel => 'رنگ';

  @override
  String get iconPickerTitle => 'انتخاب آیکن';

  @override
  String get iconPickerIconsTab => 'آیکن‌ها';

  @override
  String get iconPickerCustomTab => 'شخصی‌سازی';

  @override
  String get iconPickerSearchHint => 'جستجوی آیکن‌ها…';

  @override
  String get colorPickerTitle => 'انتخاب رنگ';

  @override
  String get colorPickerPaletteTab => 'رنگ‌ها';

  @override
  String get iconGroupMoodPeople => 'Mood & People';

  @override
  String get iconGroupHealth => 'سلامت';

  @override
  String get iconGroupWorkFinance => 'کار و امور مالی';

  @override
  String get iconGroupHabitsGoals => 'عادات و اهداف';

  @override
  String get iconGroupNature => 'طبیعت';

  @override
  String get iconGroupFoodDrink => 'غذا و نوشیدنی‌';

  @override
  String get iconGroupHome => 'خانه';

  @override
  String get iconGroupTravel => 'سفر';

  @override
  String get iconGroupSymbols => 'نمادها';

  @override
  String get tagCategoryLabel => 'دسته بندی';

  @override
  String get tagLabel => 'Tag';

  @override
  String get tagCategoryUncategorized => 'دسته بندی نشده';

  @override
  String get newCategoryTitle => 'دسته بندی جدید';

  @override
  String get shareButtonLabel => 'Share';

  @override
  String get importErrorDescription => 'Failed to import file!';

  @override
  String get exportErrorDescription => 'Failed to export file!';

  @override
  String get deleteTitle => 'پاک کردن';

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
  String get filterTagsTitle => 'فیلتر';

  @override
  String get tagFilterModeAny => 'هر برچسبی';

  @override
  String get tagFilterModeAll => 'همه برچسب‌ها';

  @override
  String get clearAllFilters => 'پاک کردن همه';

  @override
  String get noTagsFilterLabel => 'بدون برچسب';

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
  String get addTagsTitle => 'افزودن برچسب';

  @override
  String get addTagsSearchHint => 'جستجوی برچسب‌ها…';

  @override
  String get tagPickerSortManualLabel => 'ترتیب دستی';

  @override
  String get tagPickerSortUsageLabel => 'مرتب کردن بر اساس استفاده';

  @override
  String get tagFavoriteName => 'مورد علاقه‌ها';

  @override
  String get tagEnergyName => 'انرژی';

  @override
  String get tagCategoryPeopleName => 'People';

  @override
  String get tagCategoryActivitiesName => 'فعالیت‌ها';

  @override
  String get tagExerciseName => 'ورزش';

  @override
  String get tagSocializingName => 'معاشرت';

  @override
  String get tagHobbyName => '';

  @override
  String get tagEntertainmentName => 'Entertainment';

  @override
  String get tagDiningName => 'Dining';

  @override
  String get tagChoresName => 'Chores';

  @override
  String get tagCategoryEmotionsName => 'احساساتی';

  @override
  String get tagExcitedName => 'هیجان‌زده';

  @override
  String get tagGratefulName => 'سپاسگزار';

  @override
  String get tagCalmName => 'آرام';

  @override
  String get tagTiredName => 'خسته';

  @override
  String get tagAnxiousName => 'مضطرب';

  @override
  String get tagAnnoyedName => 'آزرده خاطر';

  @override
  String get welcomeLogBodyText =>
      '## به Daily You خوش آمدید\n\n> هر روز ارزش به خاطر سپردن دارد، آن را ثبت کنید!\n\n**Daily You** رایگان، [متن‌باز] (https://github.com/Demizo/Daily_You) و تحت حمایت جامعه است. بر اساس این باور ساخته شده است که دفتر خاطرات شما باید متعلق به خودتان باشد، نه یک محصول:\n\n- بدون تبلیغات\n- بدون ویژگی‌های قفل‌شده\n- بدون ردیابی یا جمع‌آوری داده‌ها\n\nچه در حال نوشتن خاطرات روزانه باشید، چه در حال تفکر، یا فقط یادداشت کردن آنچه که باعث لبخند شما شده است، **Daily You** به شما یک فضای خصوصی می‌دهد که _واقعاً متعلق به خودتان_ است.';

  @override
  String get settingsStorageTitle => 'ذخیره سازی';

  @override
  String get settingsImageQuality => 'کیفیت تصویر';

  @override
  String get settingsMediaQualityTitle => 'Media Quality';

  @override
  String get imageQualityHigh => 'زیاد';

  @override
  String get imageQualityMedium => 'متوسط';

  @override
  String get imageQualityLow => 'پایین';

  @override
  String get imageQualityNoCompression => 'بدون فشرده سازی';

  @override
  String get settingsStorageUsage => 'Storage Usage';

  @override
  String get settingsLogFolder => 'پوشه گزارش';

  @override
  String get settingsImageFolder => 'پوشه تصاویر';

  @override
  String get settingsExternalSyncTitle => 'Sync with External Location';

  @override
  String get chooseFolderHint => 'Choose a folder';

  @override
  String get warningTitle => 'هشدار';

  @override
  String get logFolderWarningDescription =>
      'اگر پوشهٔ انتخابی از قبل شامل فایل \'daily_you.db\' باشد، از آن فایل برای بازنویسی (overwrite) گزارش های موجود شما استفاده خواهد شد!';

  @override
  String get errorTitle => 'خطا';

  @override
  String get logFolderErrorDescription => 'خطا در تغییر پوشه گزارش!';

  @override
  String get imageFolderErrorDescription => 'خطا در تغییر پوشه عکس!';

  @override
  String get syncErrorDescription =>
      'Failed to sync with the external location!';

  @override
  String get backupErrorDescription => 'خطا در پشتیبانی گیری!';

  @override
  String get restoreErrorDescription => 'خطا در بازیابی پشتیبانی!';

  @override
  String get settingsBackupRestoreTitle => 'پشتیبان گیری و بازیابی';

  @override
  String get settingsBackup => 'پشتیبان گیری';

  @override
  String get settingsRestore => 'بازنشانی';

  @override
  String get settingsRestorePromptDescription =>
      'بازیابی پشتیبان اطلاعات موجود را بازنویسی خواهد کرد!';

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
    return 'درحال انتقال… $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'درحال پشتیبانی گیری… $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'درحال بازیابی اطلاعات… $percent%';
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
  String get cleanUpStatus => 'در حال تمیز کردن …';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'در حال انتقال تصاویر… $current/$total';
  }

  @override
  String get settingsExport => 'Export';

  @override
  String get settingsExportToAnotherFormat => 'خروجی به فرمت دیگر';

  @override
  String get settingsExportFormatDescription =>
      'این نباید به عنوان یک پشتیبان استفاده شود!';

  @override
  String get exportLogs => 'Export Logs';

  @override
  String get exportImages => 'Export Images';

  @override
  String get exportIncludeTitle => 'Include';

  @override
  String get settingsImport => 'Import';

  @override
  String get settingsImportFromAnotherApp => 'ورودی از یک برنامه دیگر';

  @override
  String get settingsTranslateCallToAction =>
      'همه باید به یه یادداشت روزانه دسترسی داشته باشه!';

  @override
  String get settingsHelpTranslate => 'کمک به ترجمه';

  @override
  String get importLogs => 'Import Logs';

  @override
  String get importImages => 'Import Images';

  @override
  String get logFormatTitle => 'انتخاب فرمت';

  @override
  String get logFormatDescription =>
      'فرمت اپلیکیشن دیگر ممکن است همهٔ قابلیت‌ها را پشتیبانی نکند. لطفاً مشکلات را گزارش دهید، چون فرمت‌های شخص ثالث ممکن است هر لحظه تغییر کنند. این کار به گزارش های فعلی شما آسیبی نمی‌زند!';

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
  String get formatMarkdown => 'مارک داون';

  @override
  String get formatCsv => 'CSV';

  @override
  String get formatJson => 'JSON';

  @override
  String get settingsDeleteAllLogsTitle => 'حذف همه گزارش ها';

  @override
  String get settingsDeleteAllLogsDescription =>
      'ایا می‌خواهید همه گزارش ها را حذف کنید؟';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'برای تأیید \'$prompt\' را وارد کنید. این عمل قابل بازگشت نیست!';
  }

  @override
  String get settingsLanguageTitle => 'زبان';

  @override
  String get settingsAppLanguageTitle => 'زبان برنامه';

  @override
  String get settingsOverrideAppLanguageTitle => 'نادیده گرفتن زبان برنامه';

  @override
  String get settingsSecurityTitle => 'امنیت';

  @override
  String get settingsSecurityRequirePassword => 'نیاز به گذرواژه';

  @override
  String get settingsSecurityEnterPassword => 'ورود گذرواژه';

  @override
  String get settingsSecuritySetPassword => 'تعیین گذرواژه';

  @override
  String get settingsSecurityChangePassword => 'تغییر گذرواژه';

  @override
  String get settingsSecurityPassword => 'گذرواژه';

  @override
  String get settingsSecurityConfirmPassword => 'تایید گذرواژه';

  @override
  String get settingsSecurityOldPassword => 'گذرواژه قدیمی';

  @override
  String get settingsSecurityIncorrectPassword => 'رمز اشتباه';

  @override
  String get settingsSecurityPasswordsDoNotMatch => 'گذرواژه منطبق نیست';

  @override
  String get settingsSecurityPasswordWarning =>
      'If you forget it, you won\'t be able to open Daily You.';

  @override
  String get requiredPrompt => 'نیاز است';

  @override
  String get settingsSecurityBiometricUnlock => 'بازکردن بایومتریک';

  @override
  String get unlockAppPrompt => 'قفل برنامه را باز کنید';

  @override
  String get settingsAboutTitle => 'درباره';

  @override
  String get settingsVersion => 'نسخه';

  @override
  String get settingsLicense => 'مجوز';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'کد منبع';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Licenses';

  @override
  String get settingsMadeWithLove => 'ساخته شده با ❤️';

  @override
  String get settingsConsiderSupporting => 'حمایت را در نظر بگیرید';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You is open-source';

  @override
  String get supportBannerFeedbackPrompt => 'Share your feedback';

  @override
  String get imagesTitle => 'تصاویر';

  @override
  String get audioTitle => 'Audio';

  @override
  String get videoTitle => 'Video';

  @override
  String get tagMoodTitle => 'حس و حال';

  @override
  String get calendarTagDisplayLabel => 'برچسب';

  @override
  String get selectTagTitle => 'انتخاب برچسب';

  @override
  String get labelPresentLabel => 'حال حاضر';

  @override
  String get labelAbsentLabel => 'غایب';

  @override
  String get labelCoverageLabel => 'پوشش';

  @override
  String chartDistributionTitle(Object tag) {
    return '$tag توزیع';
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
