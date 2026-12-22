import 'models.dart';
import 'episodes/ep01.dart';
import 'episodes/week1.dart';
import 'episodes/week2.dart';
import 'episodes/ep14.dart';
import 'episodes/ep30.dart';

final episodes = <int, Episode>{
  1: ep01, 2: ep02, 3: ep03, 4: ep04, 5: ep05, 6: ep06, 7: ep07,
  8: ep08, 9: ep09, 10: ep10, 11: ep11, 12: ep12, 13: ep13,
  14: ep14, 30: ep30,
};

Episode? episodeForDay(int day) => episodes[day];
