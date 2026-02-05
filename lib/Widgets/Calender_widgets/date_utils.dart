List<DateTime> getLast12Months(DateTime today) {
  List<DateTime> months = [];
  for (int i = 11; i >= 0; i--) {
    int year = today.year;
    int month = today.month - i;
    if (month <= 0) {
      month += 12;
      year -= 1;
    }
    months.add(DateTime(year, month, 1));
  }
  return months;
}
