import '../better_today/better_today_copy.dart';

/// Two lines of a headline. The accent color goes to the line about the apps
/// or the greeting, which word order puts first or second.
typedef Headline = ({String first, String second, bool accentOnSecond});

/// Everything the Foxir Apps home and contact pages say in one language.
final class FoxirCopy {
  const FoxirCopy({
    required this.betterToday,
    required this.homeTitle,
    required this.homeDescription,
    required this.contactTitle,
    required this.contactDescription,
    required this.navApps,
    required this.navContact,
    required this.homeHeadline,
    required this.homeFit,
    required this.paximusFirst,
    required this.paximusSecond,
    required this.contactHeadline,
    required this.contactFit,
    required this.email,
    required this.emailPlaceholder,
    required this.message,
    required this.messagePlaceholder,
    required this.send,
    required this.sending,
    required this.orWriteTo,
    required this.emailMissing,
    required this.emailWrong,
    required this.messageMissing,
    required this.failure,
    required this.sentHeadline,
    required this.replyTo,
    required this.backToApps,
  });

  /// The Better Today page in the same language. It brings the language's name
  /// and address, and the app's own two lines for the home page.
  final BetterTodayCopy betterToday;

  final String homeTitle;
  final String homeDescription;
  final String contactTitle;
  final String contactDescription;
  final String navApps;
  final String navContact;
  final Headline homeHeadline;

  /// Size of the headline next to the English one, so that its longer line
  /// still fits the screen.
  final double homeFit;

  final String paximusFirst;
  final String paximusSecond;
  final Headline contactHeadline;
  final double contactFit;
  final String email;
  final String emailPlaceholder;
  final String message;
  final String messagePlaceholder;
  final String send;
  final String sending;

  /// Stands before the email address.
  final String orWriteTo;

  final String emailMissing;
  final String emailWrong;
  final String messageMissing;
  final String failure;
  final Headline sentHeadline;

  /// Stands before the address the visitor typed.
  final String replyTo;

  final String backToApps;

  String get locale => betterToday.locale;
  String get homePath => betterToday.foxirPath;
  String get contactPath => homePath == '/' ? '/contact' : '$homePath/contact';
}
