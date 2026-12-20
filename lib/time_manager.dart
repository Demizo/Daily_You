// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'dart:ui' show PlatformDispatcher;

import 'package:daily_you/config_provider.dart';
import 'package:daily_you/utils/jalali_calendar_delegate.dart';
import 'package:daily_you/utils/wall_clock.dart';
import 'package:daily_you/widgets/app_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:shamsi_date/shamsi_date.dart';

class TimeManager {
  // Gregorian calendar introduced; earlier dates would be proleptic
  static final DateTime minEntryDate = DateTime(1583, 1, 1);

  static final DateTime _referenceMonday = DateTime(2024, 1, 1);

  static bool isSameDay(DateTime dayOne, DateTime dayTwo) {
    if (dayOne.year == dayTwo.year &&
        dayOne.month == dayTwo.month &&
        dayOne.day == dayTwo.day) {
      return true;
    }
    return false;
  }

  static bool isSameMonth(DateTime dayOne, DateTime dayTwo) {
    if (dayOne.year == dayTwo.year && dayOne.month == dayTwo.month) {
      return true;
    }
    return false;
  }

  static DateTime startOfDay(DateTime dateTime) {
    return dateTime.copyWith(
        hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);
  }

  static DateTime addTimeOfDay(DateTime dateTime, TimeOfDay timeOfDay) {
    return dateTime
        .add(Duration(hours: timeOfDay.hour, minutes: timeOfDay.minute));
  }

  static DateTime currentTimeOnDate(DateTime targetDate) {
    final now = WallClock.now();
    if (isSameDay(targetDate, now)) return now;
    return addTimeOfDay(startOfDay(targetDate), TimeOfDay.fromDateTime(now));
  }

  static TimeOfDay scheduledReminderTime() {
    return TimeOfDay(
        hour: ConfigProvider.instance.get(Settings.scheduledReminderHour),
        minute: ConfigProvider.instance.get(Settings.scheduledReminderMinute));
  }

  static ({TimeOfDay start, TimeOfDay end}) getReminderTimeRange() {
    return (
      start: TimeOfDay(
          hour: ConfigProvider.instance.get(Settings.reminderStartHour),
          minute: ConfigProvider.instance.get(Settings.reminderStartMinute)),
      end: TimeOfDay(
          hour: ConfigProvider.instance.get(Settings.reminderEndHour),
          minute: ConfigProvider.instance.get(Settings.reminderEndMinute)),
    );
  }

  static Future<void> setReminderTimeRange(
      ({TimeOfDay start, TimeOfDay end}) range) async {
    await ConfigProvider.instance
        .set(Settings.reminderStartHour, range.start.hour);
    await ConfigProvider.instance
        .set(Settings.reminderStartMinute, range.start.minute);
    await ConfigProvider.instance.set(Settings.reminderEndHour, range.end.hour);
    await ConfigProvider.instance
        .set(Settings.reminderEndMinute, range.end.minute);
  }

  static String timeRangeString(
      BuildContext context, ({TimeOfDay start, TimeOfDay end}) timeRange) {
    return '${timeOfDayString(context, timeRange.start)} - ${timeOfDayString(context, timeRange.end)}';
  }

  static String timeOfDayString(BuildContext context, TimeOfDay timeOfDay) {
    return localizedTimeFormat(context, TimeManager.currentLocale(context))
        .format(addTimeOfDay(startOfDay(_referenceMonday), timeOfDay));
  }

  static DateFormat localizedTimeFormat(BuildContext context, String locale) {
    if (MediaQuery.of(context).alwaysUse24HourFormat) {
      return DateFormat.Hm(locale);
    }
    return DateFormat.jm(locale);
  }

  static final Map<int, String> dayOfWeekIndexMapping = {
    0: 'monday',
    1: 'tuesday',
    2: 'wednesday',
    3: 'thursday',
    4: 'friday',
    5: 'saturday',
    6: 'sunday',
  };

  static List<String> daysOfWeekLabels(BuildContext context) {
    final formatter = DateFormat.E(TimeManager.currentLocale(context));

    List<String> days = List.generate(7, (index) {
      final day = DateTime(_referenceMonday.year, _referenceMonday.month,
          _referenceMonday.day + index);
      return formatter.format(day); // Gets localized short name
    });

    return days;
  }

  static int datesExactMonthDiff(DateTime date1, DateTime date2) {
    if (date1.day != date2.day) return -1;
    // Check if the year and month components are the same
    if (date1.year == date2.year && date1.month == date2.month) {
      return -1;
    }

    // Calculate the difference in months between the two dates
    int monthDiff = (date2.year - date1.year) * 12 + date2.month - date1.month;

    // If the absolute difference is 1, they are a month apart
    return monthDiff.abs();
  }

  static String currentLocale(BuildContext context) {
    final platformLocale = Localizations.localeOf(context);
    if (platformLocale.languageCode == "oc") {
      return Locale("fr").toString();
    }
    // Map zh_Hant to zh_TW which has Traditional Chinese data.
    if (platformLocale.languageCode == "zh" &&
        platformLocale.scriptCode == "Hant") {
      return const Locale("zh", "TW").toString();
    }
    return platformLocale.toString();
  }

  static bool isJalaliCalendar(BuildContext context) {
    final setting = ConfigProvider.instance.get(Settings.calendarSystem);
    if (setting == 'jalali') return true;
    if (setting == 'gregorian') return false;
    return Localizations.localeOf(context).languageCode == 'fa';
  }

  static bool isJalaliCalendarFromPlatform() {
    final setting = ConfigProvider.instance.get(Settings.calendarSystem);
    if (setting == 'jalali') return true;
    if (setting == 'gregorian') return false;
    return PlatformDispatcher.instance.locale.languageCode == 'fa';
  }

  static Future<DateTime?> pickDate(
    BuildContext context, {
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    bool Function(DateTime)? selectableDayPredicate,
  }) async {
    final isJalali = isJalaliCalendar(context);
    final picked = await showDatePicker(
      context: context,
      builder: (context, child) => AppDialogTransition(child: child!),
      initialDate: initialDate,
      firstDate: initialDate.isBefore(firstDate) ? initialDate : firstDate,
      lastDate: lastDate,
      selectableDayPredicate: selectableDayPredicate == null
          ? null
          : (day) => selectableDayPredicate(JalaliDate.toGregorian(day)),
      locale: isJalali ? const Locale('fa') : null,
      calendarDelegate: isJalali
          ? JalaliCalendarDelegate(WallClock.now())
          : const GregorianCalendarDelegate(),
    );
    return picked == null ? null : JalaliDate.toGregorian(picked);
  }

  // Returns true if entryDate falls on the same calendar day+month as referenceDate
  // but in a different calendar year
  static bool isOnThisDayMatch(
      DateTime entryDate, DateTime referenceDate, bool isJalali) {
    return isSameCalendarDayOfYear(entryDate, referenceDate, isJalali) &&
        calendarYearOf(entryDate, isJalali) !=
            calendarYearOf(referenceDate, isJalali);
  }

  static bool isSameCalendarDayOfYear(
      DateTime date1, DateTime date2, bool isJalali) {
    if (!isJalali) {
      return date1.day == date2.day && date1.month == date2.month;
    }
    final j1 = Jalali.fromDateTime(date1);
    final j2 = Jalali.fromDateTime(date2);
    return j1.day == j2.day && j1.month == j2.month;
  }

  static bool isFirstDayOfCalendarMonth(DateTime date, bool isJalali) {
    if (!isJalali) return date.day == 1;
    return Jalali.fromDateTime(date).day == 1;
  }

  static int calendarYearOf(DateTime date, bool isJalali) {
    if (!isJalali) return date.year;
    return Jalali.fromDateTime(date).year;
  }

  static int datesExactCalendarMonthDiff(
      DateTime date1, DateTime date2, bool isJalali) {
    if (!isJalali) return datesExactMonthDiff(date1, date2);
    final j1 = Jalali.fromDateTime(date1);
    final j2 = Jalali.fromDateTime(date2);
    if (j1.day != j2.day) return -1;
    if (j1.year == j2.year && j1.month == j2.month) return -1;
    return ((j2.year - j1.year) * 12 + j2.month - j1.month).abs();
  }

  // Returns the Jalali month name. Uses Persian script for fa locale,
  // Finglish (Latin) otherwise.
  static String jalaliMonthName(int month, String locale) {
    final f = Jalali(1400, month, 1).formatter;
    return locale.startsWith('fa') ? f.mN : f.mNFn;
  }

  static int jalaliDayNumber(DateTime date) => Jalali.fromDateTime(date).day;

  static String formatDate(DateTime date, BuildContext context) =>
      _formatDate(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatDateWithWeekday(DateTime date, BuildContext context) =>
      _formatDateWithWeekday(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatMonthDay(DateTime date, BuildContext context) =>
      _formatMonthDay(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatMonthName(DateTime date, BuildContext context) =>
      _formatMonthName(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatShortMonthName(DateTime date, BuildContext context) =>
      _formatShortMonthName(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatNarrowMonthName(DateTime date, BuildContext context) =>
      _formatNarrowMonthName(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatNarrowWeekday(int weekday, BuildContext context) =>
      DateFormat.EEEEE(currentLocale(context))
          .format(DateTime(2024, 1, weekday));

  static String formatYear(DateTime date, BuildContext context) =>
      _formatYear(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String formatMonthYear(DateTime date, BuildContext context) =>
      _formatMonthYear(date, currentLocale(context),
          isJalali: isJalaliCalendar(context));

  static String _formatDate(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.yMMMd(locale).format(date);
    final j = Jalali.fromDateTime(date);
    return '${j.formatter.d} ${jalaliMonthName(j.month, locale)} ${j.formatter.yyyy}';
  }

  static String _formatDateWithWeekday(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.yMMMEd(locale).format(date);
    final j = Jalali.fromDateTime(date);
    final weekday = DateFormat.E(locale).format(date);
    return '$weekday ${j.formatter.d} ${jalaliMonthName(j.month, locale)} ${j.formatter.yyyy}';
  }

  static String _formatMonthDay(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.MMMd(locale).format(date);
    final j = Jalali.fromDateTime(date);
    return '${j.formatter.d} ${jalaliMonthName(j.month, locale)}';
  }

  static String _formatMonthName(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.MMM(locale).format(date);
    return jalaliMonthName(Jalali.fromDateTime(date).month, locale);
  }

  static String _formatShortMonthName(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.MMM(locale).format(date);
    return jalaliMonthName(Jalali.fromDateTime(date).month, locale)
        .characters
        .take(3)
        .toString();
  }

  static String _formatNarrowMonthName(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat('MMMMM', locale).format(date);
    return jalaliMonthName(Jalali.fromDateTime(date).month, locale)
        .characters
        .first;
  }

  static String _formatYear(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat.y(locale).format(date);
    return Jalali.fromDateTime(date).formatter.yyyy;
  }

  static String _formatMonthYear(DateTime date, String locale,
      {bool isJalali = false}) {
    if (!isJalali) return DateFormat('MMMM y', locale).format(date);
    final j = Jalali.fromDateTime(date);
    return '${jalaliMonthName(j.month, locale)} ${j.formatter.yyyy}';
  }
}
