// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:foxir_web/components/bettertoday/analytics.dart' as _analytics;
import 'package:foxir_web/components/bettertoday/cta.dart' as _cta;
import 'package:foxir_web/components/bettertoday/faq.dart' as _faq;
import 'package:foxir_web/components/bettertoday/feature_copy.dart'
    as _feature_copy;
import 'package:foxir_web/components/bettertoday/footer.dart' as _footer;
import 'package:foxir_web/components/bettertoday/header.dart' as _header;
import 'package:foxir_web/components/bettertoday/hero.dart' as _hero;
import 'package:foxir_web/components/bettertoday/language_menu.dart'
    as _language_menu;
import 'package:foxir_web/components/bettertoday/language_offer.dart'
    as _language_offer;
import 'package:foxir_web/components/bettertoday/letters.dart' as _letters;
import 'package:foxir_web/components/bettertoday/masterpiece.dart'
    as _masterpiece;
import 'package:foxir_web/components/bettertoday/week_emblem.dart'
    as _week_emblem;
import 'package:foxir_web/components/common/foxir_home_link.dart'
    as _foxir_home_link;
import 'package:foxir_web/components/foxir/foxir_apps.dart' as _foxir_apps;
import 'package:foxir_web/components/foxir/foxir_footer.dart' as _foxir_footer;
import 'package:foxir_web/components/foxir/foxir_header.dart' as _foxir_header;
import 'package:foxir_web/components/foxir/foxir_hero.dart' as _foxir_hero;
import 'package:foxir_web/components/legal/legal_document_view.dart'
    as _legal_document_view;
import 'package:foxir_web/components/paximus/cta.dart' as _paximus_cta;
import 'package:foxir_web/components/paximus/features.dart' as _features;
import 'package:foxir_web/components/paximus/footer.dart' as _paximus_footer;
import 'package:foxir_web/components/paximus/header.dart' as _paximus_header;
import 'package:foxir_web/components/paximus/hero.dart' as _paximus_hero;
import 'package:foxir_web/components/vouxe/cta.dart' as _vouxe_cta;
import 'package:foxir_web/components/vouxe/features.dart' as _vouxe_features;
import 'package:foxir_web/components/vouxe/footer.dart' as _vouxe_footer;
import 'package:foxir_web/components/vouxe/header.dart' as _vouxe_header;
import 'package:foxir_web/components/vouxe/hero.dart' as _vouxe_hero;
import 'package:foxir_web/components/store_buttons.dart' as _store_buttons;
import 'package:foxir_web/pages/apps.dart' as _apps;
import 'package:foxir_web/pages/bettertoday.dart' as _bettertoday;
import 'package:foxir_web/pages/contact.dart' as _contact;
import 'package:foxir_web/pages/home.dart' as _home;
import 'package:foxir_web/pages/not_found.dart' as _not_found;
import 'package:foxir_web/pages/paximus.dart' as _paximus;
import 'package:foxir_web/pages/studio.dart' as _studio;
import 'package:foxir_web/pages/vouxe.dart' as _vouxe;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  styles: () => [
    ..._store_buttons.StoreButtons.styles,
    ..._analytics.Analytics.styles,
    ..._cta.Cta.styles,
    ..._faq.Faq.styles,
    ..._feature_copy.FeatureCopy.styles,
    ..._footer.Footer.styles,
    ..._header.Header.styles,
    ..._hero.Hero.styles,
    ..._language_menu.LanguageMenu.styles,
    ..._language_offer.LanguageOffer.styles,
    ..._letters.Letters.styles,
    ..._masterpiece.Masterpiece.styles,
    ..._week_emblem.WeekEmblem.styles,
    ..._foxir_home_link.FoxirHomeLink.styles,
    ..._foxir_apps.FoxirApps.styles,
    ..._foxir_footer.FoxirFooter.styles,
    ..._foxir_header.FoxirHeader.styles,
    ..._foxir_hero.FoxirHero.styles,
    ..._legal_document_view.LegalDocumentView.styles,
    ..._paximus_cta.Cta.styles,
    ..._features.Features.styles,
    ..._paximus_footer.Footer.styles,
    ..._paximus_header.Header.styles,
    ..._paximus_hero.Hero.styles,
    ..._vouxe_cta.Cta.styles,
    ..._vouxe_features.Features.styles,
    ..._vouxe_footer.Footer.styles,
    ..._vouxe_header.Header.styles,
    ..._vouxe_hero.Hero.styles,
    ..._apps.AppsPage.styles,
    ..._bettertoday.BetterTodayPage.styles,
    ..._contact.ContactPage.styles,
    ..._home.HomePage.styles,
    ..._not_found.NotFoundPage.styles,
    ..._paximus.PaximusPage.styles,
    ..._studio.StudioPage.styles,
    ..._vouxe.VouxePage.styles,
  ],
);
