/// A question people ask before they download, and an answer that stands on
/// its own.
typedef FaqEntry = ({String question, String answer});

/// Everything the Better Today page says in one language.
///
/// The words come from the app itself and from the store texts, so the page,
/// the store and the app call things by the same name.
///
/// Headlines may hold invisible marks for the line break: `\u00A0` and `\u2060`
/// keep two parts together, `\u200B` shows where a Japanese line may end.
final class BetterTodayCopy {
  const BetterTodayCopy({
    required this.locale,
    required this.slug,
    required this.languageName,
    required this.readHere,
    required this.pageTitle,
    required this.pageDescription,
    required this.navFeatures,
    required this.navGetApp,
    required this.heroTitle,
    required this.heroAccent,
    required this.heroText,
    required this.heroAlt,
    required this.emblemTitle,
    required this.emblemText,
    required this.emblemNote,
    required this.emblemAlt,
    required this.days,
    required this.areas,
    required this.masterpieceTitle,
    required this.masterpieceTexts,
    required this.masterpieceAlt,
    required this.analyticsTitle,
    required this.analyticsTexts,
    required this.analyticsAlt,
    required this.lettersTitle,
    required this.lettersTexts,
    required this.lettersAlt,
    required this.faqTitle,
    required this.faq,
    required this.closingLines,
    required this.madeBy,
    required this.privacyPolicy,
    required this.termsOfService,
  });

  /// BCP 47 tag, as search engines read it in `hreflang`.
  final String locale;

  /// Last part of the page's address, empty for English.
  final String slug;

  /// The language in its own words, for the language menu.
  final String languageName;

  /// Offers this page to a visitor who opened another language.
  final String readHere;

  final String pageTitle;
  final String pageDescription;
  final String navFeatures;
  final String navGetApp;
  final String heroTitle;
  final String heroAccent;
  final String heroText;
  final String heroAlt;
  final String emblemTitle;
  final String emblemText;
  final String emblemNote;
  final String emblemAlt;

  /// Monday to Saturday. Sunday is the star and has its own sentence.
  final List<String> days;

  /// The area shown for each of [days], named as in the app.
  final List<String> areas;

  final String masterpieceTitle;
  final List<String> masterpieceTexts;
  final String masterpieceAlt;
  final String analyticsTitle;
  final List<String> analyticsTexts;
  final String analyticsAlt;
  final String lettersTitle;
  final List<String> lettersTexts;
  final String lettersAlt;
  final String faqTitle;
  final List<FaqEntry> faq;

  /// The closing headline, one entry per line.
  final List<String> closingLines;

  final String madeBy;
  final String privacyPolicy;
  final String termsOfService;

  String get path => slug.isEmpty ? '/bettertoday' : '/bettertoday/$slug';

  /// The Foxir Apps home page in the same language.
  String get foxirPath => '/$slug';
}
