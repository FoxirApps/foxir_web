import 'better_today_copy.dart';
import 'better_today_de.dart';
import 'better_today_en.dart';
import 'better_today_es.dart';
import 'better_today_fr.dart';
import 'better_today_it.dart';
import 'better_today_ja.dart';
import 'better_today_ko.dart';
import 'better_today_pl.dart';
import 'better_today_pt_br.dart';
import 'better_today_tr.dart';

export 'better_today_copy.dart';
export 'better_today_en.dart';

/// Every language of the page, English first. Adding one here gives it an
/// address, a place in the language menu and its `hreflang` links.
const List<BetterTodayCopy> betterTodayLanguages = [
  betterTodayEn,
  betterTodayTr,
  betterTodayDe,
  betterTodayEs,
  betterTodayFr,
  betterTodayIt,
  betterTodayPtBr,
  betterTodayPl,
  betterTodayJa,
  betterTodayKo,
];
