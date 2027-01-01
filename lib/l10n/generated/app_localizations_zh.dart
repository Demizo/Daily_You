// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => '记得留下今日日迹！';

  @override
  String get dailyReminderDescription => '今天的日迹还没写呢…';

  @override
  String get actionTakePhoto => '拍张照';

  @override
  String get actionTakeVideo => '拍视频';

  @override
  String get actionRecordAudio => '录音';

  @override
  String get actionAddImage => '添加图片';

  @override
  String get actionAddVideo => '添加视频';

  @override
  String get actionAddAudio => '添加音频';

  @override
  String get actionToday => '今天';

  @override
  String get actionOtherDay => '前几天';

  @override
  String get pageHomeTitle => '主页';

  @override
  String get jumpToMonthTitle => '月迹跳转';

  @override
  String get jumpToLogTitle => '日迹直达';

  @override
  String get flashbacksTitle => '往昔重现';

  @override
  String get settingsFlashbacksExcludeBadDays => '排除糟糕的日子';

  @override
  String get flaskbacksEmpty => '暂无回忆…';

  @override
  String get flashbackGoodDay => '美好的一天';

  @override
  String get flashbackRandomDay => '随机的一天';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周前',
      one: '$count 周前',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 月前',
      one: '$count 月前',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年前',
      one: '$count 年前',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => '那年今日';

  @override
  String get pageGalleryTitle => '迹忆';

  @override
  String get searchLogsHint => '搜索日迹…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日迹 $count',
      one: '日迹 $count',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '天数 $count',
      one: '天数 $count',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '字数 $count',
      one: '字数 $count',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => '暂无日迹…';

  @override
  String get noResults => '无结果…';

  @override
  String get sortDateTitle => '日期';

  @override
  String get sortOrderAscendingTitle => '升序';

  @override
  String get sortOrderDescendingTitle => '降序';

  @override
  String get pageStatisticsTitle => '统计';

  @override
  String get statisticsNotEnoughData => '数据不足…';

  @override
  String get statisticsRangeOneMonth => '1 个月';

  @override
  String get statisticsRangeSixMonths => '6 个月';

  @override
  String get statisticsRangeOneYear => '1 年';

  @override
  String get statisticsRangeAllTime => '全部';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag 概览';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag 每日分布';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag 趋势';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return '$tag 影响因素';
  }

  @override
  String get chartGroupingLabel => '群组';

  @override
  String get chartGroupingDay => '天';

  @override
  String get chartGroupingWeek => '周';

  @override
  String get chartGroupingMonth => '月';

  @override
  String get chartGroupingYear => '年';

  @override
  String get chartSmoothingLabel => '平滑';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续记录天数 $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最长连续记录天数 $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '美好的日子 $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '好心情维持天数 $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续天数',
    );
    return '$_temp0';
  }

  @override
  String statsLogsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日迹',
      one: '日迹',
    );
    return '$_temp0';
  }

  @override
  String statsWordsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '字数',
      one: '字数',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '天',
      one: '天',
    );
    return '$_temp0';
  }

  @override
  String get statsLongestStreakTitle => '最长连续天数';

  @override
  String get statsWritingTitle => '写作';

  @override
  String get statsWordsPerLogTitle => '日迹平均字数';

  @override
  String get statsWordsPerDayTitle => '每日字数';

  @override
  String get statsLongestLogTitle => '最长日迹';

  @override
  String statsMostActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最活跃的几天',
      one: '最活跃的一天',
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
      other: '$totalString 天',
      one: '$totalString 天',
    );
    return '$writtenString of $_temp0';
  }

  @override
  String get statsAverageTitle => '平均';

  @override
  String get statsHighestTitle => '最高';

  @override
  String get statsLowestTitle => '最低';

  @override
  String get statsDaysLoggedTitle => '已记录天数';

  @override
  String get statsOfDaysLabel => '天数占比';

  @override
  String get statsCustomizeTitle => '自定义';

  @override
  String get errorExternalStorageAccessTitle => '无法访问外部存储';

  @override
  String get errorExternalStorageAccessDescription =>
      '如果您正在使用网络存储，请确保相关服务在线且网络连接正常。\n如果您正在使用本地存储，应用可能已失去对外部文件夹的访问权限。请前往设置，重新选择外部文件夹以授予访问权限。\n警告：在恢复对外部存储位置的访问权限之前，更改将无法同步！';

  @override
  String get errorExternalStorageAccessContinue => '继续使用本地数据库';

  @override
  String get databaseMigrationErrorTitle => '无法移动你的数据';

  @override
  String get databaseMigrationErrorDescription =>
      '您的数据是安全的，但无法移动到应用的储存中。\n\n请重试，如果问题复现，请报告这个问题。';

  @override
  String get databaseMigrationErrorRetry => '重试';

  @override
  String get databaseNewerErrorTitle => '需要更新';

  @override
  String get databaseNewerErrorDescription =>
      '您的数据已由更新版本的 Daily You 保存。此版本无法安全打开该数据。请更新应用以继续。';

  @override
  String get errorReport => '报告问题';

  @override
  String get lastModified => '最后修改时间';

  @override
  String get writeSomethingHint => '写点什么…';

  @override
  String get titleHint => '标题…';

  @override
  String get deleteLogTitle => '删除日迹';

  @override
  String get deleteLogDescription => '您确定要删除这篇日迹吗？';

  @override
  String get deletePhotoTitle => '删除图片';

  @override
  String get deletePhotoDescription => '您确定要删除这张图片吗？';

  @override
  String get deleteAttachmentTitle => '删除附件';

  @override
  String get deleteAttachmentDescription => '您要删除此附件吗？';

  @override
  String get largeAttachmentWarningTitle => '大型附件';

  @override
  String get largeAttachmentWarningDescription => '此附件较大，将增加您的备份大小。';

  @override
  String get dontShowAgain => '不再显示';

  @override
  String get pageSettingsTitle => '设置';

  @override
  String get settingsAppearanceTitle => '外观';

  @override
  String get settingsTheme => '主题模式';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色主题';

  @override
  String get themeDark => '深色主题';

  @override
  String get themeAmoled => '纯黑主题';

  @override
  String get settingsPureBlack => '纯黑深色模式';

  @override
  String get settingsFirstDayOfWeek => '一周开始日';

  @override
  String get settingsCalendarSystem => '历法系统';

  @override
  String get calendarSystemGregorian => '公历';

  @override
  String get calendarSystemJalali => '波斯历';

  @override
  String get settingsUseSystemAccentColor => '使用系统强调色';

  @override
  String get settingsCustomAccentColor => '自定义强调色';

  @override
  String get settingsFont => 'Font';

  @override
  String get settingsAddFont => 'Add font';

  @override
  String get settingsFontInvalid => 'This file could not be used as a font.';

  @override
  String get settingsShowMarkdownToolbar => '显示 Markdown 工具栏';

  @override
  String get settingsShowFlashbacks => '显示往昔重现';

  @override
  String get settingsChangeMoodIcons => '更改心情图标';

  @override
  String get moodIconPrompt => '输入一个图标';

  @override
  String get moodVeryUnpleasant => '非常不愉快';

  @override
  String get moodUnpleasant => '不愉快';

  @override
  String get moodNeutral => '一般';

  @override
  String get moodPleasant => '愉快';

  @override
  String get moodVeryPleasant => '非常愉快';

  @override
  String get settingsFlashbacksViewLayout => '往昔重现的视图布局';

  @override
  String get settingsGalleryViewLayout => '迹忆页视图布局';

  @override
  String get settingsHideImagesInGallery => '隐藏图库中的图片';

  @override
  String get settingsHideImages => '隐藏图片';

  @override
  String get pageCalendarTitle => '月历';

  @override
  String get viewLayoutList => '列表';

  @override
  String get viewLayoutGrid => '网格';

  @override
  String get settingsNotificationsTitle => '通知';

  @override
  String get settingsDailyReminderOnboarding => '开启每日提醒，保持自己的连贯性！';

  @override
  String get settingsNotificationsPermissionsPrompt => '为了按时发送提醒，应用将请求通知权限。';

  @override
  String get settingsDailyReminderTitle => '每日提醒';

  @override
  String get settingsOnThisDayDescription => '重温过去的迹忆';

  @override
  String get settingsDailyReminderDescription => '每天一次温和的提醒';

  @override
  String get settingsReminderTime => '提醒时间';

  @override
  String get settingsFixedReminderTimeTitle => '固定提醒时间';

  @override
  String get settingsFixedReminderTimeDescription => '选择一个固定的提醒时间';

  @override
  String get settingsExactAlarmsTitle => '允许闹钟和提醒权限？';

  @override
  String get settingsExactAlarmsDescription => '如果不允许闹钟和提醒权限，闹钟可能会延迟几分钟。';

  @override
  String get settingsAlwaysSendReminderTitle => '总是发送提醒';

  @override
  String get settingsAlwaysSendReminderDescription => '即使已开始撰写日迹，仍发送提醒';

  @override
  String get settingsCustomizeNotificationTitle => '自定义通知';

  @override
  String get settingsTemplatesTitle => '模板';

  @override
  String get settingsDefaultTemplate => '默认模板';

  @override
  String get manageTemplates => '管理模板';

  @override
  String get addTemplate => '选择添加模板';

  @override
  String get newTemplate => '新建模板';

  @override
  String get noTemplateTitle => '无';

  @override
  String get noTemplatesDescription => '尚未创建任何模板…';

  @override
  String get templateVariableTime => '时间';

  @override
  String get templateDefaultTimestampTitle => '时间戳';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => '每日总结';

  @override
  String get templateDefaultSummaryBody => '### 摘要\n- \n\n### 引用\n> ';

  @override
  String get templateDefaultReflectionTitle => '反思';

  @override
  String get templateDefaultReflectionBody =>
      '### 你今天最享受的是什么？\n- \n\n### 你感恩什么？\n- \n\n### 你期待什么？\n- ';

  @override
  String get settingsTagsTitle => '标签';

  @override
  String get manageTags => '管理标签';

  @override
  String get tagTypeLabelTitle => '标签';

  @override
  String get tagTypeTrackerTitle => '追踪器';

  @override
  String get nameHint => '名称';

  @override
  String get tagColorLabel => '颜色';

  @override
  String get iconPickerTitle => '选择图标';

  @override
  String get iconPickerIconsTab => '图标';

  @override
  String get iconPickerCustomTab => '自定义';

  @override
  String get iconPickerSearchHint => '搜索图标…';

  @override
  String get colorPickerTitle => '选择颜色';

  @override
  String get colorPickerPaletteTab => '颜色';

  @override
  String get iconGroupMoodPeople => '心情与人物';

  @override
  String get iconGroupHealth => '健康';

  @override
  String get iconGroupWorkFinance => '工作与金融';

  @override
  String get iconGroupHabitsGoals => '习惯与目标';

  @override
  String get iconGroupNature => '自然';

  @override
  String get iconGroupFoodDrink => '餐饮';

  @override
  String get iconGroupHome => '家居';

  @override
  String get iconGroupTravel => '旅行';

  @override
  String get iconGroupSymbols => '符号';

  @override
  String get tagCategoryLabel => '分类';

  @override
  String get tagLabel => '标签';

  @override
  String get tagCategoryUncategorized => '未分类';

  @override
  String get newCategoryTitle => '新分类';

  @override
  String get shareButtonLabel => '分享';

  @override
  String get importErrorDescription => '文件导入失败！';

  @override
  String get exportErrorDescription => '文件导出失败！';

  @override
  String get deleteTitle => '删除';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' 有 $count 篇日迹正在使用它。',
      one: ' 有 1 篇日迹正在使用它。',
      zero: '',
    );
    return '删除“$name”？$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '其 $count 个标签也将被删除。',
      one: '其 1 个标签也将被删除。',
      zero: '',
    );
    return '删除「$name」？$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return '删除「$name」？';
  }

  @override
  String get filterTagsTitle => '过滤器';

  @override
  String get tagFilterModeAny => '任意标签';

  @override
  String get tagFilterModeAll => '所有标签';

  @override
  String get clearAllFilters => '清除全部';

  @override
  String get noTagsFilterLabel => '无标签';

  @override
  String get clearFilter => '清除';

  @override
  String showLogsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '显示 $count 篇日迹',
      one: '显示 $count 篇日迹',
    );
    return '$_temp0';
  }

  @override
  String get filterPillAttachments => '附件';

  @override
  String get filterPillKeywords => '关键词';

  @override
  String get noMoodFilterLabel => '无心情';

  @override
  String get noAttachmentsFilterLabel => '无附件';

  @override
  String get noTextFilterLabel => '无文本';

  @override
  String partialMatchCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个部分匹配',
      one: '$count 个部分匹配',
    );
    return '$_temp0';
  }

  @override
  String tagCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个标签',
      one: '$count 个标签',
    );
    return '$_temp0';
  }

  @override
  String dateFilterLastMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 个月',
      one: '上个月',
    );
    return '$_temp0';
  }

  @override
  String get dateFilterCustomRange => '自定义范围';

  @override
  String get keywordFilterHint => '添加关键词…';

  @override
  String get keywordFilterMatchAll => '所有关键词';

  @override
  String get keywordFilterMatchAny => '任意关键词';

  @override
  String get keywordFilterMatchCase => '区分大小写';

  @override
  String keywordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个关键词',
      one: '$count 个关键词',
    );
    return '$_temp0';
  }

  @override
  String dateFilterRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get addTagsTitle => '添加标签';

  @override
  String get addTagsSearchHint => '搜索标签…';

  @override
  String get tagPickerSortManualLabel => '手动排序';

  @override
  String get tagPickerSortUsageLabel => '按使用次数排序';

  @override
  String get tagFavoriteName => '我的最爱';

  @override
  String get tagEnergyName => '能量';

  @override
  String get tagCategoryPeopleName => '人物';

  @override
  String get tagCategoryActivitiesName => '活动';

  @override
  String get tagExerciseName => '锻炼';

  @override
  String get tagSocializingName => '社交';

  @override
  String get tagHobbyName => '爱好';

  @override
  String get tagEntertainmentName => '娱乐';

  @override
  String get tagDiningName => '用餐';

  @override
  String get tagChoresName => '家务';

  @override
  String get tagCategoryEmotionsName => '情绪';

  @override
  String get tagExcitedName => '激动';

  @override
  String get tagGratefulName => '感激';

  @override
  String get tagCalmName => '冷静';

  @override
  String get tagTiredName => '疲倦';

  @override
  String get tagAnxiousName => '焦虑';

  @override
  String get tagAnnoyedName => '懊恼';

  @override
  String get welcomeLogBodyText =>
      '## 欢迎使用 Daily You\n\n> 每一天都值得被记住、捕捉下来！\n\n**Daily You** 是免费的、[开源](https://github.com/Demizo/Daily_You)的，并由社区支持。建立在「你的日记应该属于你，而不是某个产品」这样的理念之上：\n\n- 无广告\n- 无锁定功能\n- 无追踪或资料收集\n\n无论你是在写日记、反思，或者只是记录让你开心的瞬间，**Daily You** 都为你提供一个_真正属于你_的私密空间。';

  @override
  String get settingsStorageTitle => '存储与同步';

  @override
  String get settingsImageQuality => '图像质量';

  @override
  String get settingsMediaQualityTitle => '媒体质量';

  @override
  String get imageQualityHigh => '高';

  @override
  String get imageQualityMedium => '中';

  @override
  String get imageQualityLow => '低';

  @override
  String get imageQualityNoCompression => '无损';

  @override
  String get settingsStorageUsage => '存储用量';

  @override
  String get settingsLogFolder => '日迹存储目录';

  @override
  String get settingsImageFolder => '图片存储目录';

  @override
  String get settingsExternalSyncTitle => '与外部存储位置同步';

  @override
  String get chooseFolderHint => '选择文件夹';

  @override
  String get warningTitle => '警告';

  @override
  String get logFolderWarningDescription =>
      '所选文件夹中已包含“daily_you.db”文件，它将被用于覆盖您现有的日迹！';

  @override
  String get errorTitle => '错误';

  @override
  String get logFolderErrorDescription => '无法更改日迹目录！';

  @override
  String get imageFolderErrorDescription => '无法更改图片目录！';

  @override
  String get syncErrorDescription => '与外部存储位置同步失败！';

  @override
  String get backupErrorDescription => '创建备份失败！';

  @override
  String get restoreErrorDescription => '恢复备份失败！';

  @override
  String get settingsBackupRestoreTitle => '备份与恢复';

  @override
  String get settingsBackup => '备份数据';

  @override
  String get settingsRestore => '恢复数据';

  @override
  String get settingsRestorePromptDescription => '恢复备份将覆盖您现有的数据！';

  @override
  String get settingsBackupPasswordProtect => '使用密码保护备份';

  @override
  String get backupEncryptedTitle => '加密备份';

  @override
  String get backupEncryptedContent => '此备份受密码保护。';

  @override
  String get settingsAutoBackup => '自动备份';

  @override
  String get settingsAutoBackupLocation => '备份位置';

  @override
  String get settingsAutoBackupInterval => '备份间隔';

  @override
  String get settingsAutoBackupIntervalDaily => '每日';

  @override
  String get settingsAutoBackupIntervalWeekly => '每周';

  @override
  String get settingsAutoBackupIntervalMonthly => '每月';

  @override
  String get settingsAutoBackupMaxCount => '保留的备份数量';

  @override
  String get settingsAutoBackupRequireCharging => '仅在充电时';

  @override
  String settingsBackupLast(Object time) {
    return '上次备份：$time';
  }

  @override
  String get settingsBackupNever => '从未备份过';

  @override
  String settingsAutoBackupNext(Object time) {
    return '下次备份：$time';
  }

  @override
  String get settingsAutoBackupKeepAll => '全部';

  @override
  String get autoBackupFailedTitle => '备份失败';

  @override
  String tranferStatus(Object percent) {
    return '正在传输…$percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return '正在创建备份… $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return '正在恢复备份…$percent%';
  }

  @override
  String encryptingBackupStatus(Object percent) {
    return '正在加密备份… $percent%';
  }

  @override
  String decryptingBackupStatus(Object percent) {
    return '正在解密备份… $percent%';
  }

  @override
  String get cleanUpStatus => '正在清理…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return '正在移动图片… $current/$total';
  }

  @override
  String get settingsExport => '导出数据';

  @override
  String get settingsExportToAnotherFormat => '导出为另一种格式';

  @override
  String get settingsExportFormatDescription => '这不应该被用作备份！';

  @override
  String get exportLogs => '导出日迹';

  @override
  String get exportImages => '导出图片';

  @override
  String get exportIncludeTitle => '包含';

  @override
  String get settingsImport => '导入数据';

  @override
  String get settingsImportFromAnotherApp => '从其他应用程序导入';

  @override
  String get settingsTranslateCallToAction => '每个人都应该有权使用日迹！';

  @override
  String get settingsHelpTranslate => '协助翻译';

  @override
  String get importLogs => '导入日迹';

  @override
  String get importImages => '导入图片';

  @override
  String get logFormatTitle => '选择格式';

  @override
  String get logFormatDescription =>
      '其他应用的格式可能无法支持所有功能。若遇到任何问题请及时反馈，因为第三方格式可能随时发生变化。不过这一点不会影响现有的日迹！';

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
  String get settingsDeleteAllLogsTitle => '删除全部日迹';

  @override
  String get settingsDeleteAllLogsDescription => '您确定要删除全部的日迹吗？';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return '请输入 \'$prompt\' 以确认继续删除，此操作无法撤销！';
  }

  @override
  String get settingsLanguageTitle => '语言';

  @override
  String get settingsAppLanguageTitle => '应用程序语言';

  @override
  String get settingsOverrideAppLanguageTitle => '覆盖应用程序语言';

  @override
  String get settingsSecurityTitle => '安全';

  @override
  String get settingsSecurityRequirePassword => '使用密码解锁';

  @override
  String get settingsSecurityEnterPassword => '输入密码';

  @override
  String get settingsSecuritySetPassword => '设置密码';

  @override
  String get settingsSecurityChangePassword => '更改密码';

  @override
  String get settingsSecurityPassword => '密码';

  @override
  String get settingsSecurityConfirmPassword => '确认密码';

  @override
  String get settingsSecurityOldPassword => '旧密码';

  @override
  String get settingsSecurityIncorrectPassword => '密码错误';

  @override
  String get settingsSecurityPasswordsDoNotMatch => '密码不相符';

  @override
  String get settingsSecurityPasswordWarning => '如果你忘记了密码，你将无法打开 Daily You。';

  @override
  String get requiredPrompt => '请输入密码';

  @override
  String get settingsSecurityBiometricUnlock => '生物识别解锁';

  @override
  String get unlockAppPrompt => '解锁应用程序';

  @override
  String get settingsAboutTitle => '关于';

  @override
  String get settingsVersion => '版本';

  @override
  String get settingsLicense => '许可协议';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => '源代码';

  @override
  String get settingsOpenSourceLicenses => '开源许可';

  @override
  String get settingsMadeWithLove => '用❤️制作';

  @override
  String get settingsConsiderSupporting => '考虑支持';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You 是开源的';

  @override
  String get supportBannerFeedbackPrompt => '留下你的意见';

  @override
  String get imagesTitle => '图像';

  @override
  String get audioTitle => '音频';

  @override
  String get videoTitle => '视频';

  @override
  String get tagMoodTitle => '心情';

  @override
  String get calendarTagDisplayLabel => '标签';

  @override
  String get selectTagTitle => '选择标签';

  @override
  String get labelPresentLabel => '已设定';

  @override
  String get labelAbsentLabel => '未设定';

  @override
  String get labelCoverageLabel => '覆盖率';

  @override
  String chartDistributionTitle(Object tag) {
    return '$tag 分布';
  }

  @override
  String get shareAddToLogPickerTitle => '选择日志';

  @override
  String get attachmentAddErrorDescription => '添加附件失败！';

  @override
  String get attachmentLoadFailed => '无法打开此附件';

  @override
  String get attachmentNoAppToOpen => '没有应用可以打开此附件';

  @override
  String get recorderDiscardTitle => '要丢弃录音吗？';

  @override
  String get recorderDiscardDescription => '此录音将被删除。';

  @override
  String get recorderDiscardAction => '丢弃';

  @override
  String get recorderPermissionDenied => '录制音频需要麦克风权限';

  @override
  String get recorderErrorDescription => '录制音频失败！';

  @override
  String get gallerySelectAll => '全选';

  @override
  String get gallerySelectAction => '选择';

  @override
  String get galleryOpenAction => '打开';

  @override
  String deleteLogsMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 篇日迹？其附件也将一并删除。',
      one: '删除 $count 篇日迹？其附件也将一并删除。',
    );
    return '$_temp0';
  }

  @override
  String get newLogAction => '新日迹';

  @override
  String get removeTagsTitle => '移除标签';

  @override
  String get discardChangesTitle => '放弃更改？';

  @override
  String get discardChangesDescription => '您的更改将会丢失。';

  @override
  String get applyButtonLabel => '应用';

  @override
  String addTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将所选标签添加到 $count 篇日迹？',
      one: '将所选标签添加到 $count 篇日迹？',
    );
    return '$_temp0';
  }

  @override
  String removeTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '从 $count 篇日迹中移除所选标签？',
      one: '从 $count 篇日迹中移除所选标签？',
    );
    return '$_temp0';
  }

  @override
  String selectPartialMatchesMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '是否也选择 $count 个部分匹配？',
      one: '是否也选择 $count 个部分匹配？',
    );
    return '$_temp0';
  }

  @override
  String get selectExactMatchesOnly => '仅精确匹配';

  @override
  String get selectIncludingPartialMatches => '包含';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingContinue => '继续';

  @override
  String get onboardingFinish => '开始写日迹';

  @override
  String get onboardingImportTitle => '用过其他日记 App？';

  @override
  String get onboardingImportDescription => '导入你现有的日记，或从零开始。';

  @override
  String get onboardingStorageNote => '你之后可以在设置中更改这些选项。';

  @override
  String get onboardingWelcomeTitle => '欢迎来到 Daily You';

  @override
  String get onboardingWelcomeDescription => '每一天都值得留下痕迹。';

  @override
  String get onboardingRemindersTitle => '养成习惯';

  @override
  String get onboardingStorageTitle => '保护好你的日迹';

  @override
  String get onboardingRestore => '从备份恢复';

  @override
  String get onboardingMoodsCustomize => '自定义心情';

  @override
  String get onboardingRemindersDescription => '设置随机或定时提醒，记录你的一天。';

  @override
  String get permissionDeniedTitle => '需要权限';

  @override
  String get settingsAutoBackupNotificationsRequired => '自动备份需要通知权限才能在后台运行。';

  @override
  String get settingsRemindersNotificationsRequired => '提醒功能需要通知权限。';

  @override
  String get storagePermissionDenied => '选择文件夹需要存储权限。';

  @override
  String get statsYearInPixelsTitle => '年度心情热力图';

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

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Daily You';

  @override
  String get dailyReminderTitle => '記錄今天！';

  @override
  String get dailyReminderDescription => '寫下我的日常紀錄…';

  @override
  String get actionTakePhoto => '拍照片';

  @override
  String get actionTakeVideo => '拍影片';

  @override
  String get actionRecordAudio => '錄音';

  @override
  String get actionAddImage => '新增照片';

  @override
  String get actionAddVideo => '新增影片';

  @override
  String get actionAddAudio => '新增音檔';

  @override
  String get actionToday => '今天';

  @override
  String get actionOtherDay => '其他天';

  @override
  String get pageHomeTitle => '主頁';

  @override
  String get jumpToMonthTitle => '跳至月份';

  @override
  String get jumpToLogTitle => '跳至紀錄';

  @override
  String get flashbacksTitle => '往日重現';

  @override
  String get settingsFlashbacksExcludeBadDays => '排除糟糕的日子';

  @override
  String get flaskbacksEmpty => '暫無回憶…';

  @override
  String get flashbackGoodDay => '美好的一天';

  @override
  String get flashbackRandomDay => '隨機的一天';

  @override
  String flashbackWeek(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 週前',
      one: '$count 週前',
    );
    return '$_temp0';
  }

  @override
  String flashbackMonth(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 月前',
      one: '$count 月前',
    );
    return '$_temp0';
  }

  @override
  String flashbackYear(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年前',
      one: '$count 年前',
    );
    return '$_temp0';
  }

  @override
  String get flashbackOnThisDay => '在這一天';

  @override
  String get pageGalleryTitle => '紀錄';

  @override
  String get searchLogsHint => '搜尋紀錄…';

  @override
  String logCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 條紀錄',
      one: '$count 條紀錄',
    );
    return '$_temp0';
  }

  @override
  String dayCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
      one: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String wordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個字',
      one: '$count 個字',
    );
    return '$_temp0';
  }

  @override
  String get noLogs => '無紀錄…';

  @override
  String get noResults => '無結果…';

  @override
  String get sortDateTitle => '日期';

  @override
  String get sortOrderAscendingTitle => '升序';

  @override
  String get sortOrderDescendingTitle => '降序';

  @override
  String get pageStatisticsTitle => '統計';

  @override
  String get statisticsNotEnoughData => '資料不足…';

  @override
  String get statisticsRangeOneMonth => '1 個月';

  @override
  String get statisticsRangeSixMonths => '6 個月';

  @override
  String get statisticsRangeOneYear => '1 年';

  @override
  String get statisticsRangeAllTime => '所有時間';

  @override
  String chartSummaryTitle(Object tag) {
    return '$tag 概覽';
  }

  @override
  String chartByDayTitle(Object tag) {
    return '$tag 每日分布';
  }

  @override
  String chartOverTimeTitle(Object tag) {
    return '$tag 隨著時間的變化';
  }

  @override
  String chartInfluencesTitle(Object tag) {
    return '影響因素 $tag';
  }

  @override
  String get chartGroupingLabel => '群組';

  @override
  String get chartGroupingDay => '天';

  @override
  String get chartGroupingWeek => '週';

  @override
  String get chartGroupingMonth => '月';

  @override
  String get chartGroupingYear => '年';

  @override
  String get chartSmoothingLabel => '平滑';

  @override
  String streakCurrent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連續紀錄 $count',
    );
    return '$_temp0';
  }

  @override
  String streakLongest(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最長連續紀錄 $count',
    );
    return '$_temp0';
  }

  @override
  String streakGreatDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '美好的日子 $count',
    );
    return '$_temp0';
  }

  @override
  String streakSinceBadDay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '距離上次糟糕的一天已過去 $count',
    );
    return '$_temp0';
  }

  @override
  String streakDayLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連續天數',
    );
    return '$_temp0';
  }

  @override
  String statsLogsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '紀錄',
      one: '紀錄',
    );
    return '$_temp0';
  }

  @override
  String statsWordsLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '字數',
      one: '字數',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '天數',
      one: '天數',
    );
    return '$_temp0';
  }

  @override
  String get statsLongestStreakTitle => '最長連續天數';

  @override
  String get statsWritingTitle => '寫作';

  @override
  String get statsWordsPerLogTitle => '平均紀錄字數';

  @override
  String get statsWordsPerDayTitle => '每日字數';

  @override
  String get statsLongestLogTitle => '最長的紀錄';

  @override
  String statsMostActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最活躍的日子',
      one: '最活躍的一天',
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
      other: '$totalString 天',
      one: '$totalString 天',
    );
    return '$writtenString of $_temp0';
  }

  @override
  String get statsAverageTitle => '平均';

  @override
  String get statsHighestTitle => '最高';

  @override
  String get statsLowestTitle => '最低';

  @override
  String get statsDaysLoggedTitle => '已記錄天數';

  @override
  String get statsOfDaysLabel => '天數占比';

  @override
  String get statsCustomizeTitle => '自訂';

  @override
  String get errorExternalStorageAccessTitle => '無法存取外部儲存裝置';

  @override
  String get errorExternalStorageAccessDescription =>
      '如果您正在使用網路儲存空間，請確保服務在線且您有網路訪問的權限。\n\n否則，應用程式可能已失去對外部資料夾的權限，請前往設定並重新選擇外部資料夾以授權。\n\n警告：在恢復對外部存儲位置的訪問權限之前，任何更改將不會同步！';

  @override
  String get errorExternalStorageAccessContinue => '繼續使用本地資料庫';

  @override
  String get databaseMigrationErrorTitle => '無法移動你的資料';

  @override
  String get databaseMigrationErrorDescription =>
      '您的條目是安全的，但無法移至應用程式的儲存空間。\n\n請再試一次，如果問題持續發生，請回報該問題。';

  @override
  String get databaseMigrationErrorRetry => '重試';

  @override
  String get databaseNewerErrorTitle => '需要更新';

  @override
  String get databaseNewerErrorDescription =>
      '您的資料由較新版本的 Daily You 儲存，此版本無法安全地開啟它。請更新應用程式以繼續。';

  @override
  String get errorReport => '報告問題';

  @override
  String get lastModified => '已修改';

  @override
  String get writeSomethingHint => '寫點什麼…';

  @override
  String get titleHint => '標題…';

  @override
  String get deleteLogTitle => '刪除紀錄';

  @override
  String get deleteLogDescription => '您要刪除此紀錄嗎？';

  @override
  String get deletePhotoTitle => '刪除照片';

  @override
  String get deletePhotoDescription => '您要刪除此照片嗎？';

  @override
  String get deleteAttachmentTitle => '刪除附件';

  @override
  String get deleteAttachmentDescription => '您要刪除這個附件嗎？';

  @override
  String get largeAttachmentWarningTitle => '大型附件';

  @override
  String get largeAttachmentWarningDescription => '此附件較大，會增加您的備份大小。';

  @override
  String get dontShowAgain => '不要再次顯示';

  @override
  String get pageSettingsTitle => '設定';

  @override
  String get settingsAppearanceTitle => '外觀';

  @override
  String get settingsTheme => '主題';

  @override
  String get themeSystem => '系統';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get themeAmoled => '純黑';

  @override
  String get settingsPureBlack => '純黑深色模式';

  @override
  String get settingsFirstDayOfWeek => '一週的起始日';

  @override
  String get settingsCalendarSystem => '曆法系統';

  @override
  String get calendarSystemGregorian => '公曆';

  @override
  String get calendarSystemJalali => '波斯曆';

  @override
  String get settingsUseSystemAccentColor => '使用系統強調色';

  @override
  String get settingsCustomAccentColor => '自訂強調色';

  @override
  String get settingsShowMarkdownToolbar => '顯示 Markdown 工具列';

  @override
  String get settingsShowFlashbacks => '顯示往日重現';

  @override
  String get settingsChangeMoodIcons => '更改心情圖示';

  @override
  String get moodIconPrompt => '輸入圖示';

  @override
  String get moodVeryUnpleasant => '非常不愉快';

  @override
  String get moodUnpleasant => '不愉快';

  @override
  String get moodNeutral => '中性';

  @override
  String get moodPleasant => '愉快';

  @override
  String get moodVeryPleasant => '非常愉快';

  @override
  String get settingsFlashbacksViewLayout => '往日重現檢視佈局';

  @override
  String get settingsGalleryViewLayout => '紀錄檢視佈局';

  @override
  String get settingsHideImagesInGallery => '隱藏紀錄頁中的圖片';

  @override
  String get settingsHideImages => '隱藏圖片';

  @override
  String get pageCalendarTitle => '月曆';

  @override
  String get viewLayoutList => '清單';

  @override
  String get viewLayoutGrid => '網格';

  @override
  String get settingsNotificationsTitle => '通知';

  @override
  String get settingsDailyReminderOnboarding => '開啟每日提醒，助你持之以恆！';

  @override
  String get settingsNotificationsPermissionsPrompt =>
      '為了在隨機或您設定的時間發送提醒，系統將請求「定時鬧鐘」權限。';

  @override
  String get settingsDailyReminderTitle => '每日提醒';

  @override
  String get settingsOnThisDayDescription => '重溫過去的回憶';

  @override
  String get settingsDailyReminderDescription => '每日的溫馨提醒';

  @override
  String get settingsReminderTime => '提醒時間';

  @override
  String get settingsFixedReminderTimeTitle => '固定提醒時間';

  @override
  String get settingsFixedReminderTimeDescription => '選擇一個固定的時間來設置提醒';

  @override
  String get settingsExactAlarmsTitle => '允許鬧鐘與提醒權限？';

  @override
  String get settingsExactAlarmsDescription => '除非您允許鬧鐘與提醒權限，否則鬧鐘可能會延遲幾分鐘。';

  @override
  String get settingsAlwaysSendReminderTitle => '總是發送提醒';

  @override
  String get settingsAlwaysSendReminderDescription => '即使日記已經開始，仍需發送提醒';

  @override
  String get settingsCustomizeNotificationTitle => '自訂通知';

  @override
  String get settingsTemplatesTitle => '模板';

  @override
  String get settingsDefaultTemplate => '預設模板';

  @override
  String get manageTemplates => '管理模板';

  @override
  String get addTemplate => '新增模板';

  @override
  String get newTemplate => '新增模板';

  @override
  String get noTemplateTitle => '無';

  @override
  String get noTemplatesDescription => '尚未建立模板…';

  @override
  String get templateVariableTime => '時間';

  @override
  String get templateDefaultTimestampTitle => '時間戳記';

  @override
  String templateDefaultTimestampBody(Object date, Object time) {
    return '$date - $time:';
  }

  @override
  String get templateDefaultSummaryTitle => '每日摘要';

  @override
  String get templateDefaultSummaryBody => '### 摘要\n- \n\n### 引用\n> ';

  @override
  String get templateDefaultReflectionTitle => '反思';

  @override
  String get templateDefaultReflectionBody =>
      '### 你今天最開心的是什麼？\n- \n\n### 你感恩什麼？\n- \n\n### 你最期待什麼？\n- ';

  @override
  String get settingsTagsTitle => '標籤';

  @override
  String get manageTags => '管理標籤';

  @override
  String get tagTypeLabelTitle => '標籤';

  @override
  String get tagTypeTrackerTitle => '追蹤器';

  @override
  String get nameHint => '名稱';

  @override
  String get tagColorLabel => '顏色';

  @override
  String get iconPickerTitle => '選擇圖示';

  @override
  String get iconPickerIconsTab => '圖示';

  @override
  String get iconPickerCustomTab => '自訂';

  @override
  String get iconPickerSearchHint => '搜尋圖示…';

  @override
  String get colorPickerTitle => '選擇顏色';

  @override
  String get colorPickerPaletteTab => '顏色';

  @override
  String get iconGroupMoodPeople => '心情與人物';

  @override
  String get iconGroupHealth => '健康';

  @override
  String get iconGroupWorkFinance => '工作&金融';

  @override
  String get iconGroupHabitsGoals => '習慣&目標';

  @override
  String get iconGroupNature => '自然';

  @override
  String get iconGroupFoodDrink => '餐飲';

  @override
  String get iconGroupHome => '家';

  @override
  String get iconGroupTravel => '旅行';

  @override
  String get iconGroupSymbols => '符號';

  @override
  String get tagCategoryLabel => '分類';

  @override
  String get tagLabel => '標籤';

  @override
  String get tagCategoryUncategorized => '未分類';

  @override
  String get newCategoryTitle => '新分類';

  @override
  String get shareButtonLabel => '分享';

  @override
  String get importErrorDescription => '檔案匯入失敗！';

  @override
  String get exportErrorDescription => '檔案匯出失敗！';

  @override
  String get deleteTitle => '刪除';

  @override
  String deleteTagMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' 它被用於 $count 條紀錄中。',
      one: ' 它被用於 1 條紀錄中。',
      zero: '',
    );
    return '刪除「$name」？$_temp0';
  }

  @override
  String deleteCategoryMessage(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '其 $count 個標籤也將被刪除。',
      one: '其 1 個標籤也將被刪除。',
      zero: '',
    );
    return '刪除「$name」？$_temp0';
  }

  @override
  String deleteTemplateMessage(Object name) {
    return '刪除「$name」？';
  }

  @override
  String get filterTagsTitle => '過濾器';

  @override
  String get tagFilterModeAny => '任意標籤';

  @override
  String get tagFilterModeAll => '所有標籤';

  @override
  String get clearAllFilters => '清除全部';

  @override
  String get noTagsFilterLabel => '沒有標籤';

  @override
  String get clearFilter => '清除';

  @override
  String showLogsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count 則紀錄',
      one: 'Show $count 則紀錄',
    );
    return '$_temp0';
  }

  @override
  String get filterPillAttachments => '附件';

  @override
  String get filterPillKeywords => '關鍵字';

  @override
  String get noMoodFilterLabel => '沒有心情';

  @override
  String get noAttachmentsFilterLabel => '沒有附件';

  @override
  String get noTextFilterLabel => '沒有文字';

  @override
  String partialMatchCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 部分符合',
      one: '$count 部分符合',
    );
    return '$_temp0';
  }

  @override
  String tagCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個標籤',
      one: '$count 個標籤',
    );
    return '$_temp0';
  }

  @override
  String dateFilterLastMonths(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $count 個月',
      one: '上個月',
    );
    return '$_temp0';
  }

  @override
  String get dateFilterCustomRange => '自訂區間';

  @override
  String get keywordFilterHint => '新增關鍵字…';

  @override
  String get keywordFilterMatchAll => '所有關鍵字';

  @override
  String get keywordFilterMatchAny => '任何關鍵字';

  @override
  String get keywordFilterMatchCase => '區分大小寫';

  @override
  String keywordCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個關鍵字',
      one: '$count 個關鍵字',
    );
    return '$_temp0';
  }

  @override
  String dateFilterRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get addTagsTitle => '新增標籤';

  @override
  String get addTagsSearchHint => '搜尋標籤…';

  @override
  String get tagPickerSortManualLabel => '手動排序';

  @override
  String get tagPickerSortUsageLabel => '依使用次數排序';

  @override
  String get tagFavoriteName => '我的最愛';

  @override
  String get tagEnergyName => '能量';

  @override
  String get tagCategoryPeopleName => '人物';

  @override
  String get tagCategoryActivitiesName => '活動';

  @override
  String get tagExerciseName => '運動';

  @override
  String get tagSocializingName => '社交';

  @override
  String get tagHobbyName => '愛好';

  @override
  String get tagEntertainmentName => '娛樂';

  @override
  String get tagDiningName => '用餐';

  @override
  String get tagChoresName => '家務';

  @override
  String get tagCategoryEmotionsName => '情緒';

  @override
  String get tagExcitedName => '激動';

  @override
  String get tagGratefulName => '感激';

  @override
  String get tagCalmName => '冷靜';

  @override
  String get tagTiredName => '疲倦';

  @override
  String get tagAnxiousName => '焦慮';

  @override
  String get tagAnnoyedName => '懊惱';

  @override
  String get welcomeLogBodyText =>
      '## 歡迎使用 Daily You\n\n> 每一天都值得被記住、被捕捉下來！\n\n**Daily You** 是免費的、[開源](https://github.com/Demizo/Daily_You)的，並由社群支援。建立在「你的日記應該屬於你，而不是某個產品」這樣的信念之上：\n\n- 無廣告\n- 無鎖定功能\n- 無追蹤或資料蒐集\n\n無論你是在寫日誌、反思，還是只是記錄讓你微笑的事，**Daily You** 都為你提供一個_真正屬於你_的私密空間。';

  @override
  String get settingsStorageTitle => '存儲與同步';

  @override
  String get settingsImageQuality => '影像品質';

  @override
  String get settingsMediaQualityTitle => '媒體品質';

  @override
  String get imageQualityHigh => '高';

  @override
  String get imageQualityMedium => '中';

  @override
  String get imageQualityLow => '低';

  @override
  String get imageQualityNoCompression => '不壓縮';

  @override
  String get settingsStorageUsage => '儲存空間使用量';

  @override
  String get settingsLogFolder => '紀錄資料夾';

  @override
  String get settingsImageFolder => '影像資料夾';

  @override
  String get settingsExternalSyncTitle => '與外部儲存位置同步';

  @override
  String get chooseFolderHint => '選擇資料夾';

  @override
  String get warningTitle => '警告';

  @override
  String get logFolderWarningDescription =>
      '選定的資料夾中已經包含一個 \'daily_you.db\' 文件，它將覆蓋您現有的紀錄！';

  @override
  String get errorTitle => '錯誤';

  @override
  String get logFolderErrorDescription => '更改紀錄資料夾失敗！';

  @override
  String get imageFolderErrorDescription => '更改影像資料夾失敗！';

  @override
  String get syncErrorDescription => '無法與外部儲存位置同步！';

  @override
  String get backupErrorDescription => '備份建立失敗！';

  @override
  String get restoreErrorDescription => '備份還原失敗！';

  @override
  String get settingsBackupRestoreTitle => '備份與還原';

  @override
  String get settingsBackup => '備份';

  @override
  String get settingsRestore => '還原';

  @override
  String get settingsRestorePromptDescription => '還原備份將覆蓋您現有的資料！';

  @override
  String get settingsBackupPasswordProtect => '密碼保護備份';

  @override
  String get backupEncryptedTitle => '加密備份';

  @override
  String get backupEncryptedContent => '此備份受密碼保護。';

  @override
  String get settingsAutoBackup => '自動備份';

  @override
  String get settingsAutoBackupLocation => '備份位置';

  @override
  String get settingsAutoBackupInterval => '備份間隔';

  @override
  String get settingsAutoBackupIntervalDaily => '每日';

  @override
  String get settingsAutoBackupIntervalWeekly => '每週';

  @override
  String get settingsAutoBackupIntervalMonthly => '每月';

  @override
  String get settingsAutoBackupMaxCount => '要保留的備份';

  @override
  String get settingsAutoBackupRequireCharging => '僅在充電時';

  @override
  String settingsBackupLast(Object time) {
    return '上次備份 $time';
  }

  @override
  String get settingsBackupNever => '從未備份過';

  @override
  String settingsAutoBackupNext(Object time) {
    return '下次備份 $time';
  }

  @override
  String get settingsAutoBackupKeepAll => '全部';

  @override
  String get autoBackupFailedTitle => '備份失敗';

  @override
  String tranferStatus(Object percent) {
    return '正在轉移… $percent%';
  }

  @override
  String creatingBackupStatus(Object percent) {
    return '正在建立備份… $percent%';
  }

  @override
  String restoringBackupStatus(Object percent) {
    return '正在還原備份… $percent%';
  }

  @override
  String encryptingBackupStatus(Object percent) {
    return '正在加密備份… $percent%';
  }

  @override
  String decryptingBackupStatus(Object percent) {
    return '正在解密備份… $percent%';
  }

  @override
  String get cleanUpStatus => '正在清理…';

  @override
  String migratingImagesStatus(Object current, Object total) {
    return '正在移轉照片… $current/$total';
  }

  @override
  String get settingsExport => '匯出';

  @override
  String get settingsExportToAnotherFormat => '匯出為其他格式';

  @override
  String get settingsExportFormatDescription => '這不應該被用來備份！';

  @override
  String get exportLogs => '匯出紀錄';

  @override
  String get exportImages => '匯出影像';

  @override
  String get exportIncludeTitle => '包含';

  @override
  String get settingsImport => '匯入';

  @override
  String get settingsImportFromAnotherApp => '從其他應用程式匯入';

  @override
  String get settingsTranslateCallToAction => '每個人都應該有權使用日記！';

  @override
  String get settingsHelpTranslate => '協助翻譯';

  @override
  String get importLogs => '匯入紀錄';

  @override
  String get importImages => '匯入影像';

  @override
  String get logFormatTitle => '選擇格式';

  @override
  String get logFormatDescription =>
      '其他應用程式的格式可能不支援所有功能，且第三方格式可能隨時發生變化，發現任何問題請向我們回報。這並不會影響現有日誌！';

  @override
  String get formatDiaro => 'Diaro';

  @override
  String get formatOneShot => 'OneShot';

  @override
  String get formatMarkdown => 'Markdown';

  @override
  String get formatCsv => 'CSV';

  @override
  String get formatJson => 'JSON';

  @override
  String get settingsDeleteAllLogsTitle => '刪除所有紀錄';

  @override
  String get settingsDeleteAllLogsDescription => '您要刪除所有紀錄嗎？';

  @override
  String settingsDeleteAllLogsPrompt(Object prompt) {
    return '輸入「\'$prompt\'」以確認，此操作無法撤銷！';
  }

  @override
  String get settingsLanguageTitle => '語言';

  @override
  String get settingsAppLanguageTitle => '應用程式語言';

  @override
  String get settingsOverrideAppLanguageTitle => '覆寫應用程式語言';

  @override
  String get settingsSecurityTitle => '安全';

  @override
  String get settingsSecurityRequirePassword => '使用密碼解鎖';

  @override
  String get settingsSecurityEnterPassword => '輸入密碼';

  @override
  String get settingsSecuritySetPassword => '設定密碼';

  @override
  String get settingsSecurityChangePassword => '更換密碼';

  @override
  String get settingsSecurityPassword => '密碼';

  @override
  String get settingsSecurityConfirmPassword => '確認密碼';

  @override
  String get settingsSecurityOldPassword => '舊密碼';

  @override
  String get settingsSecurityIncorrectPassword => '密碼錯誤';

  @override
  String get settingsSecurityPasswordsDoNotMatch => '密碼不相符';

  @override
  String get settingsSecurityPasswordWarning => '如果你忘記了，就無法打開 Daily You。';

  @override
  String get requiredPrompt => '必填';

  @override
  String get settingsSecurityBiometricUnlock => '生物辨識解鎖';

  @override
  String get unlockAppPrompt => '解鎖應用程式';

  @override
  String get settingsAboutTitle => '關於';

  @override
  String get settingsVersion => '版本';

  @override
  String get settingsLicense => '授權';

  @override
  String get licenseGPLv3 => 'GPL-3.0';

  @override
  String get settingsSourceCode => '原始碼';

  @override
  String get settingsOpenSourceLicenses => '開源授權條款';

  @override
  String get settingsMadeWithLove => '用❤️製作';

  @override
  String get settingsConsiderSupporting => '考慮支持';

  @override
  String get supportBannerOpenSourceTitle => 'Daily You 是開源的';

  @override
  String get supportBannerFeedbackPrompt => '分享您的回饋';

  @override
  String get imagesTitle => '影像';

  @override
  String get audioTitle => '音檔';

  @override
  String get videoTitle => '影片';

  @override
  String get tagMoodTitle => '心情';

  @override
  String get calendarTagDisplayLabel => '標籤';

  @override
  String get selectTagTitle => '選擇標籤';

  @override
  String get labelPresentLabel => '已設定';

  @override
  String get labelAbsentLabel => '未設定';

  @override
  String get labelCoverageLabel => '覆蓋率';

  @override
  String chartDistributionTitle(Object tag) {
    return '$tag 分佈';
  }

  @override
  String get shareAddToLogPickerTitle => '選擇一個紀錄';

  @override
  String get attachmentAddErrorDescription => '無法新增附件！';

  @override
  String get attachmentLoadFailed => '無法開啟此附件';

  @override
  String get attachmentNoAppToOpen => '沒有應用程式可以開啟此附件';

  @override
  String get recorderDiscardTitle => '要捨棄錄音嗎？';

  @override
  String get recorderDiscardDescription => '此錄音將會被刪除。';

  @override
  String get recorderDiscardAction => '捨棄';

  @override
  String get recorderPermissionDenied => '需要麥克風權限才能錄製音訊';

  @override
  String get recorderErrorDescription => '錄音失敗！';

  @override
  String get gallerySelectAll => '全選';

  @override
  String get gallerySelectAction => '選擇';

  @override
  String get galleryOpenAction => '打開';

  @override
  String deleteLogsMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '刪除 $count 筆紀錄？其附件也將一併刪除。',
      one: '刪除 $count 筆紀錄？其附件也將一併刪除。',
    );
    return '$_temp0';
  }

  @override
  String get newLogAction => '新紀錄';

  @override
  String get removeTagsTitle => '刪除標籤';

  @override
  String get discardChangesTitle => '要捨棄變更嗎？';

  @override
  String get discardChangesDescription => '您的變更將會遺失。';

  @override
  String get applyButtonLabel => '應用';

  @override
  String addTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要將選取的標籤加入 $count 筆紀錄嗎？',
      one: '要將選取的標籤加入 $count 筆紀錄嗎？',
    );
    return '$_temp0';
  }

  @override
  String removeTagsConfirmMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要從 $count 筆紀錄中移除所選標籤嗎？',
      one: '要從 $count 筆紀錄中移除所選標籤嗎？',
    );
    return '$_temp0';
  }

  @override
  String selectPartialMatchesMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '也要選取 $count 個部分符合項目嗎？',
      one: '也要選取 $count 個部分符合項目嗎？',
    );
    return '$_temp0';
  }

  @override
  String get selectExactMatchesOnly => '僅完全符合';

  @override
  String get selectIncludingPartialMatches => '包含';

  @override
  String get onboardingSkip => '跳過';

  @override
  String get onboardingContinue => '繼續';

  @override
  String get onboardingFinish => '開始記錄';

  @override
  String get onboardingImportTitle => '來自其他應用程式？';

  @override
  String get onboardingImportDescription => '匯入你現有的紀錄，或重新開始。';

  @override
  String get onboardingStorageNote => '您可以稍後於設定中更改。';

  @override
  String get onboardingWelcomeTitle => '歡迎來到 Daily You';

  @override
  String get onboardingWelcomeDescription => '每一天都值得被記住。';

  @override
  String get onboardingRemindersTitle => '養成習慣';

  @override
  String get onboardingStorageTitle => '保護您的紀錄安全';

  @override
  String get onboardingRestore => '從備份還原';

  @override
  String get onboardingMoodsCustomize => '自訂心情';

  @override
  String get onboardingRemindersDescription => '設定隨機或排程提醒，記錄你的一天。';

  @override
  String get permissionDeniedTitle => '需要權限';

  @override
  String get settingsAutoBackupNotificationsRequired => '自動備份需要通知權限，才能在背景執行。';

  @override
  String get settingsRemindersNotificationsRequired => '提醒需要通知權限。';

  @override
  String get storagePermissionDenied => '選擇資料夾需要儲存權限。';

  @override
  String get statsYearInPixelsTitle => '年度心情熱力圖';
}
