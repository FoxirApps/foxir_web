import 'foxir_copy.dart';
import 'foxir_de.dart';
import 'foxir_en.dart';
import 'foxir_es.dart';
import 'foxir_fr.dart';
import 'foxir_it.dart';
import 'foxir_ja.dart';
import 'foxir_ko.dart';
import 'foxir_pl.dart';
import 'foxir_pt_br.dart';
import 'foxir_tr.dart';

export 'foxir_copy.dart';
export 'foxir_en.dart';

/// Every language of the home and contact pages, English first. Adding one here
/// gives it its addresses, a place in the language menu and `hreflang` links.
const List<FoxirCopy> foxirLanguages = [
  foxirEn,
  foxirTr,
  foxirDe,
  foxirEs,
  foxirFr,
  foxirIt,
  foxirPtBr,
  foxirPl,
  foxirJa,
  foxirKo,
];
