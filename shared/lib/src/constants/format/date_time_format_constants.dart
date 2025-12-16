class DateTimeFormatConstants {
  DateTimeFormatConstants._();

  static const uiDateDmy = 'dd/MM/yyyy';
  static const uiTimeHm = 'HH:mm';
  static const uiDateTime = 'dd/MM/yyyy HH:mm';
  static const uiDateOnly = 'dd';
  static const uiMonthOnly = 'MMM';
  static const uiFullMonthAndYear = 'MMMM yyyy';

  static const appServerRequest = 'yyyy-MM-dd';

  static const String? appServerResponse = null; // null <=> Iso8601
}
