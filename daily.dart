const themes = ['Emojis', 'Movies', 'Footballers', 'Countries'];
final _launch = DateTime.utc(2027, 1, 1);

int dayNumber(DateTime now) {
  final d = DateTime.utc(now.year, now.month, now.day).difference(_launch).inDays + 1;
  return d < 1 ? 1 : d;
}

String themeForDay(int day) => themes[(day - 1) % themes.length];

int indexForDay(int day, int listLength) => ((day - 1) ~/ themes.length) % listLength;
