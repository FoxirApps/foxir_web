import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/foxir/foxir_arrow.dart';
import '../components/foxir/foxir_hero.dart';
import '../components/foxir/foxir_screen.dart';
import '../constants/theme.dart';
import '../l10n/foxir/foxir_copy.dart';

/// Contact page: an email address and a message, sent through Web3Forms. Served
/// at `/contact` in English and at `/tr/contact` and so on in the other
/// languages.
///
/// Without JavaScript the form posts itself and the browser checks the fields.
class ContactPage extends StatelessComponent {
  const ContactPage({required this.copy, super.key});

  final FoxirCopy copy;

  @override
  Component build(BuildContext context) {
    return FoxirScreen(
      copy: copy,
      isContactPage: true,
      children: [
        FoxirHero(headline: copy.contactHeadline, fit: copy.contactFit),
        section(
          classes: 'contact',
          attributes: {'aria-label': copy.navContact},
          [
            form(
              id: 'contact-form',
              action: foxirWeb3FormsEndpoint,
              method: .post,
              [
                const input(type: .hidden, name: 'access_key', value: foxirWeb3FormsAccessKey),
                const input(type: .hidden, name: 'subject', value: 'New message from Foxir Apps contact'),
                // Only bots fill this in.
                const input(
                  type: .checkbox,
                  name: 'botcheck',
                  attributes: {'style': 'display:none', 'tabindex': '-1', 'autocomplete': 'off'},
                ),
                _field(
                  id: 'contact-email',
                  name: copy.email,
                  control: input(
                    type: .email,
                    id: 'contact-email',
                    name: 'email',
                    attributes: {
                      'placeholder': copy.emailPlaceholder,
                      'autocomplete': 'email',
                      'required': '',
                      'aria-labelledby': 'contact-email-name',
                      'aria-describedby': 'contact-email-error',
                    },
                  ),
                ),
                _field(
                  id: 'contact-message',
                  name: copy.message,
                  control: textarea(
                    id: 'contact-message',
                    name: 'message',
                    rows: 1,
                    required: true,
                    placeholder: copy.messagePlaceholder,
                    attributes: {
                      'maxlength': '5000',
                      'aria-labelledby': 'contact-message-name',
                      'aria-describedby': 'contact-message-error',
                    },
                    [],
                  ),
                ),
                div(classes: 'contact-end', [
                  p([
                    .text('${copy.orWriteTo} '),
                    const a(classes: 'contact-mail', href: 'mailto:$foxirEmail', [.text(foxirEmail)]),
                  ]),
                  button(
                    type: .submit,
                    id: 'contact-send',
                    classes: 'contact-button',
                    [
                      span([.text(copy.send)]),
                      const FoxirArrow(),
                    ],
                  ),
                ]),
                const p(
                  id: 'contact-failure',
                  classes: 'contact-error',
                  attributes: {'role': 'alert'},
                  [],
                ),
              ],
            ),
            div(
              id: 'contact-sent',
              attributes: const {'hidden': '', 'tabindex': '-1'},
              [
                p(classes: 'contact-reply', [
                  .text('${copy.replyTo} '),
                  const strong(id: 'contact-address', []),
                ]),
                div(classes: 'contact-end', [
                  a(classes: 'contact-button', href: copy.homePath, [.text(copy.backToApps)]),
                ]),
              ],
            ),
          ],
        ),
        script(
          id: 'contact-copy',
          attributes: const {'type': 'application/json'},
          content: jsonEncode({
            'send': copy.send,
            'sending': copy.sending,
            'emailMissing': copy.emailMissing,
            'emailWrong': copy.emailWrong,
            'messageMissing': copy.messageMissing,
            'failure': copy.failure,
            'sentFirst': copy.sentHeadline.first,
            'sentSecond': copy.sentHeadline.second,
          }),
        ),
        const script(content: _formScript),
      ],
    );
  }

  /// A row like those of the home page. The whole row belongs to the label, so
  /// a click anywhere on it reaches the field.
  Component _field({required String id, required String name, required Component control}) {
    return label(classes: 'field', htmlFor: id, [
      span(id: '$id-name', classes: 'field-name', [.text(name)]),
      control,
      span(id: '$id-error', classes: 'contact-error', []),
    ]);
  }

  static const _formScript = r'''
(function () {
  const copy = JSON.parse(document.getElementById('contact-copy').textContent);
  const form = document.getElementById('contact-form');
  const sent = document.getElementById('contact-sent');
  const send = document.getElementById('contact-send');
  const failure = document.getElementById('contact-failure');
  const email = form.elements.email;
  const message = form.elements.message;

  // The fields explain themselves in the page's own words.
  form.noValidate = true;

  function explain(field, text) {
    document.getElementById(field.id + '-error').textContent = text;
    if (text) field.setAttribute('aria-invalid', 'true');
    else field.removeAttribute('aria-invalid');
  }

  function busy(isBusy) {
    send.disabled = isBusy;
    send.firstElementChild.textContent = isBusy ? copy.sending : copy.send;
  }

  function grow() {
    message.style.height = 'auto';
    message.style.height = message.scrollHeight + 'px';
  }

  function showSent(address) {
    const headline = document.querySelector('.hero');
    headline.querySelector('.hero-first').textContent = copy.sentFirst;
    headline.querySelector('.hero-second').textContent = copy.sentSecond;
    document.getElementById('contact-address').textContent = address;
    form.reset();
    form.hidden = true;
    sent.hidden = false;
    sent.focus({ preventScroll: true });
    scrollTo({ top: 0 });
    // Once the new headline is in place, the fox takes a lap around it.
    setTimeout(() => dispatchEvent(new Event('foxir:fly')), 250);
  }

  email.addEventListener('input', () => explain(email, ''));
  message.addEventListener('input', () => {
    explain(message, '');
    grow();
  });
  addEventListener('resize', grow);

  form.addEventListener('submit', (event) => {
    event.preventDefault();
    if (send.disabled) return;

    const address = email.value.trim();
    const isAddress = /^\S+@\S+\.\S+$/.test(address);
    const hasMessage = message.value.trim() !== '';
    failure.textContent = '';
    explain(email, isAddress ? '' : address ? copy.emailWrong : copy.emailMissing);
    explain(message, hasMessage ? '' : copy.messageMissing);
    if (!isAddress || !hasMessage) {
      (isAddress ? message : email).focus();
      return;
    }

    busy(true);
    fetch(form.action, {
      method: 'POST',
      body: new FormData(form),
      headers: { Accept: 'application/json' },
      // Lets the message arrive even if the visitor leaves the page right away.
      keepalive: true,
      signal: AbortSignal.timeout ? AbortSignal.timeout(20000) : undefined
    })
      .then((response) => response.json())
      .then((result) => {
        if (!result.success) throw new Error(result.message);
        showSent(address);
      })
      .catch(() => {
        failure.textContent = copy.failure;
      })
      .finally(() => busy(false));
  });

  // Browsers can put text back into the fields, and bring back a page that was
  // left while it was sending.
  addEventListener('pageshow', () => {
    busy(false);
    if (!form.hidden) grow();
  });
})();
''';

  static const _rule = BorderSide(style: .solid, color: foxirRule, width: Unit.pixels(2));

  @css
  static List<StyleRule> get styles => [
    // One size down from the home page, for the longer second line.
    css('.foxir.contact-page .hero').styles(
      raw: {'font-size': 'min(var(--fit) * 0.116 * min(100vw, 1440px), clamp(62px, 8.2vw, var(--cap)))'},
    ),
    css('.foxir .contact', [
      css('&').styles(
        border: const Border.only(top: _rule),
        fontSize: 17.px,
      ),
      css('.field', [
        css('&').styles(
          display: .grid,
          border: const Border.only(bottom: _rule),
          cursor: .text,
          alignItems: .start,
          raw: {
            'grid-template-columns': 'minmax(0, 5fr) minmax(0, 7fr)',
            'gap': '4px 32px',
            // 34px on a tall screen, less on a short laptop.
            'padding-block': 'clamp(16px, 16svh - 110px, 34px)',
            'transition': 'border-color 160ms ease',
          },
        ),
        css('&:focus-within').styles(raw: {'border-color': foxirAccent.value}),
        css('&:hover .field-name, &:focus-within .field-name').styles(color: foxirAccent),
        css('.contact-error').styles(raw: {'grid-column': '2'}),
      ]),
      css('.field-name').styles(
        fontFamily: foxirDisplayFont,
        fontWeight: .w800,
        letterSpacing: (-0.04).em,
        lineHeight: 1.em,
        textTransform: .upperCase,
        raw: {'font-size': 'clamp(40px, 5.2vw, 76px)', 'transition': 'color 160ms ease'},
      ),
      css('.field :is(input, textarea)', [
        css('&').styles(
          display: .block,
          width: 100.percent,
          minHeight: 44.px,
          border: .none,
          outline: const Outline(style: .none),
          overflow: .hidden,
          color: foxirInk,
          backgroundColor: Colors.transparent,
          raw: {
            'padding-top': 'clamp(6px, 1.2vw, 18px)',
            'font': 'inherit',
            'font-size': 'clamp(20px, 1.75vw, 25px)',
            'line-height': '1.4',
            'caret-color': foxirAccent.value,
            'resize': 'none',
          },
        ),
        css('&::placeholder').styles(opacity: 1, color: foxirFaint),
        // Keeps the dark ground when the browser fills the field in.
        css('&:-webkit-autofill').styles(
          raw: {'-webkit-text-fill-color': foxirInk.value, 'transition': 'background-color 99999s'},
        ),
      ]),
      css('.contact-error', [
        css('&').styles(color: foxirError, fontSize: 1.rem, lineHeight: 1.4.em),
        css('&:empty').styles(display: .none),
      ]),
      css('#contact-failure').styles(padding: .only(top: 16.px)),
      css('.contact-end').styles(
        display: .flex,
        padding: .only(top: 28.px),
        flexWrap: .wrap,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: Gap(column: 32.px, row: 16.px),
        color: foxirMuted,
      ),
      css('.contact-mail', [
        css('&').styles(
          color: foxirInk,
          textDecoration: const TextDecoration(line: .underline),
          raw: {'text-decoration-thickness': '1px', 'text-underline-offset': '5px'},
        ),
        css('&:hover').styles(color: foxirAccent),
      ]),
      css('.contact-button', [
        css('&').styles(
          display: .flex,
          minHeight: 60.px,
          padding: .symmetric(horizontal: 30.px),
          border: .none,
          cursor: .pointer,
          justifyContent: .center,
          alignItems: .center,
          gap: .all(14.px),
          color: foxirBg,
          fontFamily: foxirDisplayFont,
          fontSize: 21.px,
          fontWeight: .w800,
          letterSpacing: (-0.01).em,
          lineHeight: 1.em,
          textTransform: .upperCase,
          backgroundColor: foxirAccent,
          raw: {'transition': 'background-color 160ms ease'},
        ),
        css('&:hover, &:focus-visible, &:disabled').styles(backgroundColor: foxirInk),
        css('&:focus-visible').styles(
          raw: {'outline': '2px solid ${foxirAccent.value}', 'outline-offset': '4px'},
        ),
        css('&:disabled').styles(cursor: .progress),
      ]),
      css('#contact-sent').styles(outline: const Outline(style: .none)),
      css('.contact-reply', [
        css('&').styles(
          padding: .symmetric(vertical: 34.px),
          border: const Border.only(bottom: _rule),
          color: foxirMuted,
          lineHeight: 1.5.em,
          raw: {'font-size': 'clamp(19px, 1.75vw, 25px)'},
        ),
        css('strong').styles(
          color: foxirInk,
          fontWeight: .w400,
          raw: {'overflow-wrap': 'anywhere'},
        ),
      ]),
    ]),
    css.media(const MediaQuery.screen(maxWidth: Unit.pixels(700)), [
      css('.foxir .contact', [
        css('.field').styles(
          raw: {'grid-template-columns': 'minmax(0, 1fr)', 'padding-block': '26px 22px'},
        ),
        css('.field .contact-error').styles(raw: {'grid-column': '1'}),
        css('.field-name').styles(fontSize: 32.px),
        css('.field :is(input, textarea)').styles(
          padding: .only(top: 8.px),
          fontSize: 19.px,
        ),
        css('.contact-end').styles(
          padding: .only(top: 24.px),
          flexDirection: .columnReverse,
          alignItems: .start,
          gap: .all(10.px),
        ),
        css('.contact-button').styles(width: 100.percent),
        css('.contact-mail').styles(
          display: .inlineBlock,
          raw: {'padding-block': '10px'},
        ),
      ]),
    ]),
    css.media(const MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
      css('.foxir .contact :is(.field, .field-name, .contact-button)').styles(raw: {'transition': 'none'}),
    ]),
  ];
}
