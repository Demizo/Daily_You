// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => 'Напиши про сегодняшний день!';

  @override
  String get dailyReminderDescription => 'Заполнить свою ежедневную запись…';

  @override
  String get actionTakePhoto => 'Сделать фото';

  @override
  String get actionTakeVideo => 'Снять видео';

  @override
  String get actionRecordAudio => 'Запись звука';

  @override
  String get actionAddImage => 'Добавить изображение';

  @override
  String get actionAddVideo => 'Добавить видео';

  @override
  String get actionAddAudio => 'Добавить аудио';

  @override
  String get actionToday => 'Сегодня';

  @override
  String get actionOtherDay => 'Другой день';

  @override
  String get pageHomeTitle => 'Домашняя';

  @override
  String get jumpToMonthTitle => 'Выбрать месяц';

  @override
  String get jumpToLogTitle => 'Выбрать день';

  @override
  String get flashbacksTitle => 'Воспоминания';

  @override
  String get settingsFlashbacksExcludeBadDays => 'Не учитывать плохие дни';

  @override
  String get flaskbacksEmpty => 'Воспоминаний пока нет…';

  @override
  String get flashbackGoodDay => 'Хороший день';

  @override
  String get flashbackRandomDay => 'Случайный день';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Недель назад',
      few: '$count Недели назад',
      one: '$count Неделя назад',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Месяцев назад',
      few: '$count Месяца назад',
      one: '$count Месяц назад',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Лет назад',
      few: '$count Года назад',
      one: '$count Год назад',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => 'В этот день';

  @override
  String get pageGalleryTitle => 'Галерея';

  @override
  String get searchLogsHint => 'Искать записи…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слов',
      many: '$count слов',
      few: '$count слова',
      one: '$count слово',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => 'Нет записей…';

  @override
  String get noResults => 'Результаты отсутствуют…';

  @override
  String get sortDateTitle => 'Дата';

  @override
  String get sortOrderAscendingTitle => 'По возрастанию';

  @override
  String get sortOrderDescendingTitle => 'По убыванию';

  @override
  String get pageStatisticsTitle => 'Статистика';

  @override
  String get statisticsNotEnoughData => 'Недостаточно данных…';

  @override
  String get statisticsRangeOneMonth => '1 Месяц';

  @override
  String get statisticsRangeSixMonths => '6 Месяцев';

  @override
  String get statisticsRangeOneYear => '1 Год';

  @override
  String get statisticsRangeAllTime => 'Все время';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag: сводка';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag по дням';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag по времени';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return 'Влияния $tag';
  }

  @override
  String get chartGroupingLabel => 'Группировка';

  @override
  String get chartGroupingDay => 'День';

  @override
  String get chartGroupingWeek => 'Неделя';

  @override
  String get chartGroupingMonth => 'Месяц';

  @override
  String get chartGroupingYear => 'Год';

  @override
  String get chartSmoothingLabel => 'Сглаживание';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дней подряд $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Макс. дней подряд $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Несколько дней $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дни с последнего Плохого Дня $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дней подряд',
      few: 'дня подряд',
      one: 'день подряд',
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
  String get statsLongestStreakTitle => 'Максимум дней';

  @override
  String get statsWritingTitle => 'Журналирование';

  @override
  String get statsWordsPerLogTitle => 'Слов за запись';

  @override
  String get statsWordsPerDayTitle => 'Words per Day';

  @override
  String get statsLongestLogTitle => 'Наибольшая запись';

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
  String get statsAverageTitle => 'Средний';

  @override
  String get statsHighestTitle => 'Самый высокий';

  @override
  String get statsLowestTitle => 'Самый низкий';

  @override
  String get statsDaysLoggedTitle => 'Дней с записью';

  @override
  String get statsOfDaysLabel => 'Дней';

  @override
  String get statsCustomizeTitle => 'Изменить';

  @override
  String get errorExternalStorageAccessTitle =>
      'Нет доступа к внешнему хранилищу';

  @override
  String get errorExternalStorageAccessDescription =>
      'Если вы используете сетевое хранилище, убедитесь, что оно работает и у вас есть доступ к Интернету.\n\nВ противном случае, приложение могло потерять разрешение для доступа к внешней папке. Откройте настройки и выберите внешнюю папку снова, чтобы предоставить доступ.\n\nВнимание, изменения не будут синхронизироваться, пока доступ к внешнему хранилищу не будет восстановлен!';

  @override
  String get errorExternalStorageAccessContinue =>
      'Продолжить с локальным хранением данных';

  @override
  String get databaseMigrationErrorTitle => 'Не смогли перенести ваши данные';

  @override
  String get databaseMigrationErrorDescription =>
      'Ваши записи в безопасности, но их не удалось переместить в хранилище приложения.\n\nПопробуйте еще раз и сообщите о проблеме, если она повторится.';

  @override
  String get databaseMigrationErrorRetry => 'Повторить';

  @override
  String get databaseNewerErrorTitle => 'Требуется обновление';

  @override
  String get databaseNewerErrorDescription =>
      'Ваши данные были сохранены более новой версией Daily You. Эта версия не может безопасно открыть их. Обновите приложение, чтобы продолжить.';

  @override
  String get errorReport => 'Сообщить о проблеме';

  @override
  String get lastModified => 'Изменено';

  @override
  String get writeSomethingHint => 'Напишите что-нибудь…';

  @override
  String get titleHint => 'Название…';

  @override
  String get deleteLogTitle => 'Удалить запись';

  @override
  String get deleteLogDescription => 'Вы хотите удалить эту запись?';

  @override
  String get deletePhotoTitle => 'Удалить фото';

  @override
  String get deletePhotoDescription => 'Вы хотите удалить это фото?';

  @override
  String get deleteAttachmentTitle => 'Удалить вложение';

  @override
  String get deleteAttachmentDescription => 'Вы хотите удалить это вложение?';

  @override
  String get largeAttachmentWarningTitle => 'Большое вложение';

  @override
  String get largeAttachmentWarningDescription =>
      'Этот файл имеет большой размер и увеличит объем вашей резервной копии.';

  @override
  String get dontShowAgain => 'Больше не показывать';

  @override
  String get pageSettingsTitle => 'Настройки';

  @override
  String get settingsAppearanceTitle => 'Внешний вид';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeSystem => 'Система';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Темная';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get settingsPureBlack => 'Pure black dark mode';

  @override
  String get settingsFirstDayOfWeek => 'Первый день недели';

  @override
  String get settingsCalendarSystem => 'Тип календаря';

  @override
  String get calendarSystemGregorian => 'Григорианский календарь';

  @override
  String get calendarSystemJalali => 'Джалали';

  @override
  String get settingsUseSystemAccentColor =>
      'Использовать акцентный цвет как в системе';

  @override
  String get settingsCustomAccentColor => 'Пользовательский акцентный цвет';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar =>
      'Показать панель инструментов Markdown';

  @override
  String get settingsShowFlashbacks => 'Показать воспоминания';

  @override
  String get settingsChangeMoodIcons => 'Изменить значки настроения';

  @override
  String get moodIconPrompt => 'Введите значок (емодзи)';

  @override
  String get moodVeryUnpleasant => 'Очень неприятный';

  @override
  String get moodUnpleasant => 'Неприятный';

  @override
  String get moodNeutral => 'Нейтральное';

  @override
  String get moodPleasant => 'Приятный';

  @override
  String get moodVeryPleasant => 'Очень приятный';

  @override
  String get settingsFlashbacksViewLayout => 'Отображение флеш-беков';

  @override
  String get settingsGalleryViewLayout => 'Отображение галереи';

  @override
  String get settingsHideImagesInGallery => 'Скрыть изображения в галерее';

  @override
  String get settingsHideImages => 'Скрыть изображения';

  @override
  String get pageCalendarTitle => 'Календарь';

  @override
  String get viewLayoutList => 'Список';

  @override
  String get viewLayoutGrid => 'Сетка';

  @override
  String get settingsNotificationsTitle => 'Уведомления';

  @override
  String get settingsDailyReminderOnboarding =>
      'Включи ежедневные напоминания, чтобы оставаться последовательным!';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      'Будет запрошено разрешение «Планирование будильников» для отправки напоминания в случайный момент или в выбранное время.';

  @override
  String get settingsDailyReminderTitle => 'Ежедневное напоминание';

  @override
  String get settingsOnThisDayDescription =>
      'Вернитесь к прошлым воспоминаниям';

  @override
  String get settingsDailyReminderDescription =>
      'Удобное пуш-уведомление на каждый день';

  @override
  String get settingsReminderTime => 'Время напоминания';

  @override
  String get settingsFixedReminderTimeTitle =>
      'Фиксированное время напоминания';

  @override
  String get settingsFixedReminderTimeDescription =>
      'Выберите фиксированное время напоминания';

  @override
  String get settingsExactAlarmsTitle => 'Разрешить точные напоминания?';

  @override
  String get settingsExactAlarmsDescription =>
      'Напоминания могут быть задерженны на несколько минут если не разрешить точные напоминания.';

  @override
  String get settingsAlwaysSendReminderTitle => 'Всегда напоминать';

  @override
  String get settingsAlwaysSendReminderDescription =>
      'Напоминать, даже если запись уже начата';

  @override
  String get settingsCustomizeNotificationTitle => 'Настроить уведомления';

  @override
  String get settingsTemplatesTitle => 'Шаблоны';

  @override
  String get settingsDefaultTemplate => 'Шаблон по умолчанию';

  @override
  String get manageTemplates => 'Управление шаблонами';

  @override
  String get addTemplate => 'Добавить шаблон';

  @override
  String get newTemplate => 'Новый шаблон';

  @override
  String get noTemplateTitle => 'Нет';

  @override
  String get noTemplatesDescription => 'Нет созданных шаблонов…';

  @override
  String get templateVariableTime => 'Время';

  @override
  String get templateDefaultTimestampTitle => 'Временная метка';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => 'Итог дня';

  @override
  String get templateDefaultSummaryBody => '### Итог\n- \n\n### Цитата\n> ';

  @override
  String get templateDefaultReflectionTitle => 'Рефлексия';

  @override
  String get templateDefaultReflectionBody =>
      'Что вам понравилось сегодня?\n- \n\nЗа что вы благодарны?\n- \n\n### Чего вы с нетерпением ждёте?\n- ';

  @override
  String get settingsTagsTitle => 'Теги';

  @override
  String get manageTags => 'Управлять тегами';

  @override
  String get tagTypeLabelTitle => 'Этикетка';

  @override
  String get tagTypeTrackerTitle => 'Трекер';

  @override
  String get nameHint => 'Имя';

  @override
  String get tagColorLabel => 'Цвет';

  @override
  String get iconPickerTitle => 'Выберите значок';

  @override
  String get iconPickerIconsTab => 'Иконки';

  @override
  String get iconPickerCustomTab => 'Обычай';

  @override
  String get iconPickerSearchHint => 'Значки поиска…';

  @override
  String get colorPickerTitle => 'Выберите цвет';

  @override
  String get colorPickerPaletteTab => 'Цвета';

  @override
  String get iconGroupMoodPeople => 'Настроение и люди';

  @override
  String get iconGroupHealth => 'Здоровье';

  @override
  String get iconGroupWorkFinance => 'Работа и финансы';

  @override
  String get iconGroupHabitsGoals => 'Привычки и цели';

  @override
  String get iconGroupNature => 'Природа';

  @override
  String get iconGroupFoodDrink => 'Еда и напитки';

  @override
  String get iconGroupHome => 'Дом';

  @override
  String get iconGroupTravel => 'Путешествовать';

  @override
  String get iconGroupSymbols => 'Символы';

  @override
  String get tagCategoryLabel => 'Категория';

  @override
  String get tagLabel => 'Ярлык';

  @override
  String get tagCategoryUncategorized => 'Без категории';

  @override
  String get newCategoryTitle => 'Новая категория';

  @override
  String get shareButtonLabel => 'Поделиться';

  @override
  String get importErrorDescription => 'Не удалось импортировать файл!';

  @override
  String get exportErrorDescription => 'Не удалось экспортировать файл!';

  @override
  String get deleteTitle => 'Удалить';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Он используется в $count логах.',
      one: ' Используется в 1 логе.',
      zero: '',
    );
    return 'Исключить \"$name\"?$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' Его теги ($count) также будут удалены.',
      one: ' Его 1 тег также будет удален.',
    );
    return 'Исключить \"$name\"?$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return 'Исключить \"$name\"?';
  }

  @override
  String get filterTagsTitle => 'Фильтр';

  @override
  String get tagFilterModeAny => 'Любой';

  @override
  String get tagFilterModeAll => 'Все теги';

  @override
  String get clearAllFilters => 'Все';

  @override
  String get noTagsFilterLabel => 'Нет тегов';

  @override
  String get clearFilter => 'Отчистить';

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
  String get filterPillAttachments => 'Вложения';

  @override
  String get filterPillKeywords => 'Ключевые слова';

  @override
  String get noMoodFilterLabel => 'Без настроения';

  @override
  String get noAttachmentsFilterLabel => 'Без вложений';

  @override
  String get noTextFilterLabel => 'Без текста';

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
  String get dateFilterCustomRange => 'Выбрать диапазон';

  @override
  String get keywordFilterHint => 'Добавьте ключевое слово…';

  @override
  String get keywordFilterMatchAll => 'Все ключевые слова';

  @override
  String get keywordFilterMatchAny => 'Любое ключевое слово';

  @override
  String get keywordFilterMatchCase => 'Соответствие регистру';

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
  String get addTagsTitle => 'Добавить теги';

  @override
  String get addTagsSearchHint => 'Поиск тегов…';

  @override
  String get tagPickerSortManualLabel => 'Ручной заказ';

  @override
  String get tagPickerSortUsageLabel => 'Сортировка по использованию';

  @override
  String get tagFavoriteName => 'Закладки';

  @override
  String get tagEnergyName => 'Энергия';

  @override
  String get tagCategoryPeopleName => 'Люди';

  @override
  String get tagCategoryActivitiesName => 'Занятия';

  @override
  String get tagExerciseName => 'Упражнения';

  @override
  String get tagSocializingName => 'Общение';

  @override
  String get tagHobbyName => 'Хобби';

  @override
  String get tagEntertainmentName => 'Развлечение';

  @override
  String get tagDiningName => 'Dining';

  @override
  String get tagChoresName => 'Дела по дому';

  @override
  String get tagCategoryEmotionsName => 'Эмоции';

  @override
  String get tagExcitedName => 'В восторге';

  @override
  String get tagGratefulName => 'Благодарен';

  @override
  String get tagCalmName => 'Спокоен';

  @override
  String get tagTiredName => 'Уставший(ая)';

  @override
  String get tagAnxiousName => 'Беспокоюсь';

  @override
  String get tagAnnoyedName => 'Раздраженн(ена)';

  @override
  String get welcomeLogBodyText =>
      '## Добро пожаловать в Daily You\n\n> каждый день полон новых приключений, запомните их!\n\n**Daily You** ничего не стоит, [имеет открытую кодовую базу](https://github.com/Demizo/Daily_You), и поддержен сообществом. Построен вокруг веры что дневник должен быть вашим, и не является продуктом:\n\n- Без реклам\n- Без заблокированных функций\n- Без слежки или сбора данных пользователя\n\nНе важно ведёти вы журнал, размышляете, или просто пишете почему вы улыбнулись, **Daily You** даёт вам частное место которое _по настоящему ваше_.';

  @override
  String get settingsStorageTitle => 'Хранилище и синхронизация';

  @override
  String get settingsImageQuality => 'Качество изображения';

  @override
  String get settingsMediaQualityTitle => 'Качество медиафайлов';

  @override
  String get imageQualityHigh => 'Высокое';

  @override
  String get imageQualityMedium => 'Среднее';

  @override
  String get imageQualityLow => 'Низкое';

  @override
  String get imageQualityNoCompression => 'Без сжатия';

  @override
  String get settingsStorageUsage => 'Storage Usage';

  @override
  String get settingsLogFolder => 'Папка для записей';

  @override
  String get settingsImageFolder => 'Папка для картинок';

  @override
  String get settingsExternalSyncTitle => 'Синхронизировать с другой папкой';

  @override
  String get chooseFolderHint => 'Выберете папку';

  @override
  String get warningTitle => 'Внимание';

  @override
  String get logFolderWarningDescription =>
      'Выбранная папка уже содержит файл \'daily_you.db\', существующие записи будут перезаписаны!';

  @override
  String get errorTitle => 'Ошибка';

  @override
  String get logFolderErrorDescription =>
      'Не удалось поменять папку для записей!';

  @override
  String get imageFolderErrorDescription =>
      'Не удалось поменять папку для картинок!';

  @override
  String get syncErrorDescription =>
      'Не удалось синхронизировать с внешним местоположением!';

  @override
  String get backupErrorDescription => 'Не удалось создать резервную копию!';

  @override
  String get restoreErrorDescription =>
      'Не удалось восстановить резервную копию!';

  @override
  String get settingsBackupRestoreTitle => 'Резервная копия и востановление';

  @override
  String get settingsBackup => 'Резервная копия';

  @override
  String get settingsRestore => 'Восстановить';

  @override
  String get settingsRestorePromptDescription =>
      'Откат к резервной копии перезапишет существующие данные!';

  @override
  String get settingsBackupPasswordProtect =>
      'Защитить резервную копию паролем';

  @override
  String get backupEncryptedTitle => 'Зашифрованная резервная запись';

  @override
  String get backupEncryptedContent => 'Резервная запись защищена паролем.';

  @override
  String get settingsAutoBackup => 'Автоматическое создание резервной копии';

  @override
  String get settingsAutoBackupLocation => 'Локация резервной копии';

  @override
  String get settingsAutoBackupInterval => 'Частота создания резервной копии';

  @override
  String get settingsAutoBackupIntervalDaily => 'Каждый день';

  @override
  String get settingsAutoBackupIntervalWeekly => 'Каждую неделю';

  @override
  String get settingsAutoBackupIntervalMonthly => 'Каждый месяц';

  @override
  String get settingsAutoBackupMaxCount =>
      'Резервные копии, которые следует сохранить';

  @override
  String get settingsAutoBackupRequireCharging =>
      'Только во время зарядки девйса';

  @override
  String settingsBackupLast(Object time) {
    return 'Время создания последней резервной копии $time';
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
    return 'Перемещение... $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return 'Создание резервной копии...$percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return 'Откат из резервной копии... $percent%';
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
  String get cleanUpStatus => 'Прибираемся…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return 'Migrating photos… $current/$total';
  }

  @override
  String get settingsExport => 'Экспорт';

  @override
  String get settingsExportToAnotherFormat => 'Сохранить в другом формате';

  @override
  String get settingsExportFormatDescription =>
      'Не используйте это как резервную копию!';

  @override
  String get exportLogs => 'Экспорт записей';

  @override
  String get exportImages => 'Экспорт изображений';

  @override
  String get exportIncludeTitle => 'Include';

  @override
  String get settingsImport => 'Импорт';

  @override
  String get settingsImportFromAnotherApp => 'Импорт из другого приложения';

  @override
  String get settingsTranslateCallToAction => 'Каждому нужен журнал!';

  @override
  String get settingsHelpTranslate => 'Помогите с переводом';

  @override
  String get importLogs => 'Импорт записей';

  @override
  String get importImages => 'Импорт изображений';

  @override
  String get logFormatTitle => 'Выбрать формат';

  @override
  String get logFormatDescription =>
      'Формат другого приложения может не поддерживать все функции. Пожалуйста, сообщайте о любых проблемах, так как сторонние форматы могут изменяться в любое время. Это не повлияет на существующие записи!';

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
  String get settingsDeleteAllLogsTitle => 'Удалить все записи';

  @override
  String get settingsDeleteAllLogsDescription =>
      'Вы уверены, что хотите удалить все свои записи?';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return 'Введите \'$prompt\', чтобы подтвердить. Это действие безвозвратно!';
  }

  @override
  String get settingsLanguageTitle => 'Язык';

  @override
  String get settingsAppLanguageTitle => 'Язык приложения';

  @override
  String get settingsOverrideAppLanguageTitle => 'Заменить язык приложения';

  @override
  String get settingsSecurityTitle => 'Безопасность';

  @override
  String get settingsSecurityRequirePassword => 'Требовать пароль';

  @override
  String get settingsSecurityEnterPassword => 'Введите пароль';

  @override
  String get settingsSecuritySetPassword => 'Установить пароль';

  @override
  String get settingsSecurityChangePassword => 'Сменить пароль';

  @override
  String get settingsSecurityPassword => 'Пароль';

  @override
  String get settingsSecurityConfirmPassword => 'Подтверждение пароля';

  @override
  String get settingsSecurityOldPassword => 'Старый пароль';

  @override
  String get settingsSecurityIncorrectPassword => 'Неверный пароль';

  @override
  String get settingsSecurityPasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get settingsSecurityPasswordWarning =>
      'If you forget it, you won\'t be able to open Daily You.';

  @override
  String get requiredPrompt => 'При входе требуется пароль';

  @override
  String get settingsSecurityBiometricUnlock => 'Отпечаток пальца';

  @override
  String get unlockAppPrompt => 'Разблокировка дневника';

  @override
  String get settingsAboutTitle => 'О программе';

  @override
  String get settingsVersion => 'Версия';

  @override
  String get settingsLicense => 'Лицензия';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => 'Исходный код';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Licenses';

  @override
  String get settingsMadeWithLove => 'Сделано с ❤️';

  @override
  String get settingsConsiderSupporting => 'подумайте о поддержке проекта';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You is open-source';

  @override
  String get supportBannerFeedbackPrompt => 'Share your feedback';

  @override
  String get imagesTitle => 'Изображения';

  @override
  String get audioTitle => 'Audio';

  @override
  String get videoTitle => 'Video';

  @override
  String get tagMoodTitle => 'Настроение';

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
