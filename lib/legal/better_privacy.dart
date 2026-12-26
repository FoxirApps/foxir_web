import 'legal_document.dart';

const betterPrivacy = LegalDocument(
  title: 'Privacy Policy for Better Today Mobile App',
  lastUpdated: 'December 2026',
  sections: [
    LegalSection(
      heading: 'Introduction',
      blocks: [
        LegalParagraph(
          'This Privacy Policy explains how Better Today Mobile App (“we,” “us,” or “our”) '
          'collects, uses, maintains, and discloses information from users (“User” or “you”) '
          'of the Better Today mobile application (“App”) and the website at '
          'https://foxirapps.co/bettertoday (“Website”).',
        ),
      ],
    ),
    LegalSection(
      heading: 'Information We Collect',
      blocks: [
        LegalParagraph('We collect the following types of information:'),
        LegalTerm(
          'Account Information',
          'You can use the App with a guest account, which only has a random account ID. '
          'If you sign in with Apple, Google, or an email address, we also receive your '
          'email address and, where the service provides them, your name and profile '
          'picture. The name and the picture you choose in the App are saved with your '
          'account.',
        ),
        LegalTerm(
          'Your Entries',
          'This includes your daily answers, focus areas, notes, the promise you write '
          'when you start, and the letters you write to your future self, together with '
          'their dates and how you say a promise went.',
        ),
        LegalTerm(
          'Time Zone',
          'We save the time zone of your phone with your account and your check-ins, and '
          'the hour of a check-in, so that your days and streaks follow your own '
          'calendar. The App never asks for access to your location.',
        ),
        LegalTerm(
          'Subscription Information',
          'This includes your plan, purchase history, and subscription status, processed '
          'through the App Store, Google Play, and RevenueCat. Card and payment details '
          'stay with Apple or Google. We never receive them. RevenueCat works out your '
          'country from your IP address.',
        ),
        LegalTerm(
          'Messages to Us',
          'When you send feedback in the App, we receive your message together with your '
          'name, email address, account ID, platform, and app version.',
        ),
        LegalTerm(
          'Device Information',
          'This includes device model, operating system version, app version, language '
          'and region settings, and crash reports. We do not add your account or your '
          'entries to crash reports.',
        ),
        LegalTerm(
          'Notifications',
          'OneSignal processes your account ID and device information such as model, '
          'language, and time zone. If you allow notifications, it also processes the '
          'push token of your device.',
        ),
        LegalTerm(
          'Anonymous Usage Statistics',
          'From version 2.0 on, we count which steps are used in the App, such as '
          'onboarding pages, screens opened, whether a check-in was saved, and whether a '
          'plan was viewed or purchased, together with the app language and the region '
          'set on your phone. We use Mixpanel for this and store the statistics in the '
          'European Union. They are recorded under a random ID that is not linked to '
          'your account, is not used in other apps or for advertising, and is replaced '
          'after 13 months at the latest. They never contain your name, email address, '
          'daily answers, focus areas, notes, or letters.',
        ),
        LegalTerm(
          'Firebase Analytics',
          'The App also uses Firebase Analytics by Google, which automatically records '
          'events such as app opens, sessions, updates, and in-app purchases under its '
          'own identifier for the App on your device. On Android this can include the '
          'advertising ID. Google also works out an approximate location, such as your '
          'country and city, from your IP address. We do not add your account, name, or '
          'entries to it.',
        ),
      ],
    ),
    LegalSection(
      heading: 'How We Use Information',
      blocks: [
        LegalParagraph('We use the collected information for the following purposes:'),
        LegalTerm(
          'Core Functionality',
          'Personal data is used to save your daily check-ins, display your progress, '
          'maintain your streak counts, keep your letters until you open them, and sync '
          'data across your devices.',
        ),
        LegalTerm(
          'Account and Subscription Management',
          'Personal data is used to verify your subscription and restore purchases. '
          'Payments are processed by Apple or Google.',
        ),
        LegalTerm(
          'Personalization and Growth Insights',
          'Your entries are used to show you your own calendar, emblems, and analyses. '
          'They are not used for advertising.',
        ),
        LegalTerm(
          'App Improvement and Analytics',
          'Non-personal data is used for crash reporting and for anonymous statistics on '
          'how the App is used, so that we can improve it.',
        ),
        LegalTerm(
          'Communications',
          'Personal data is used to send notifications if you allow them, to send '
          'service-related and optional emails, and to provide customer support.',
        ),
        LegalParagraph('We do not sell your personal information.'),
      ],
    ),
    LegalSection(
      heading: 'Legal Bases (GDPR)',
      blocks: [
        LegalParagraph(
          'We process your data based on one or more of the following legal grounds: '
          '(a) your consent, (b) performance of a contract to provide the App, '
          '(c) our legitimate interests in ensuring App security and improvement, or '
          '(d) compliance with legal obligations.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Data Sharing',
      blocks: [
        LegalParagraph('We may share your information in the following cases:'),
        LegalTerm(
          'Service Providers',
          'We share data with trusted processors necessary to operate Better Today: '
          'Google Firebase for hosting, authentication, crash reports, and app settings, '
          'RevenueCat for subscriptions, OneSignal for push notifications, and Mixpanel '
          'and Firebase Analytics for usage statistics. The App also loads its '
          'handwriting font from Google Fonts, which receives your IP address when the '
          'font is downloaded.',
        ),
        LegalTerm(
          'Legal Requirements',
          'We may disclose information if required by law, court order, or to protect '
          'our legal rights.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Where Your Data Is Stored',
      blocks: [
        LegalParagraph(
          'Your account and entries are stored in Google Cloud data centers in the '
          'European Union. Our service providers may also process data in other '
          'countries, including the United States, under the safeguards described in '
          'their own data protection terms.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Google API Services & Limited Use',
      blocks: [
        LegalParagraph(
          'Any data obtained through Google APIs (e.g., Google Sign-In) is used solely '
          'to provide Better Today features and is handled in accordance with the Google '
          'API Services User Data Policy, including its Limited Use requirements.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Security Measures',
      blocks: [
        LegalParagraph('We use the following measures to protect your data:'),
        LegalBullets([
          'Data is encrypted in transit (TLS).',
          'Your account and entries are encrypted at rest (AES-256) in Google Cloud Firestore.',
          'Access rules let only your own account read your entries and letters through the App.',
        ]),
        LegalParagraph(
          'No method of storage or transmission is completely secure, so we cannot '
          'guarantee absolute security.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Data Retention & Deletion',
      blocks: [
        LegalTerm(
          'Active Account',
          'Your data is retained as long as your account remains active.',
        ),
        LegalTerm(
          'Deletion Request',
          'You can delete your account at any time in the App under Settings or by '
          'emailing us. We process email deletion requests within 30 days.',
        ),
        LegalTerm(
          'What Is Deleted',
          'Deleting your account permanently removes your profile, check-ins, notes, '
          'promises, letters, and the feedback you sent from our database. If a '
          'technical backup exists at that time, the copy in it is removed within 90 '
          'days.',
        ),
        LegalTerm(
          'What May Remain',
          'Apple, Google, and RevenueCat keep purchase records, and OneSignal may keep a '
          'device record that is no longer signed in to your account. You can email us '
          'to have the records we control at RevenueCat and OneSignal deleted as well. '
          'Deleting your account does not cancel a subscription. Please cancel it in '
          'your App Store or Google Play settings.',
        ),
        LegalTerm(
          'Anonymous Usage Statistics',
          'Statistics are not linked to your account, so we cannot find or delete the entries '
          'of a single person. Deleting your account replaces the random ID on your device.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Your Privacy Controls',
      blocks: [
        LegalParagraph('You have the following options to manage your data:'),
        LegalBullets([
          'Access/Export: Request a copy of your data.',
          'Correction: Update your personal details directly in the App.',
          'Deletion: Delete your data as described above.',
          'Usage Statistics: Turn off “Anonymous usage data” at any time in the App under Settings (version 2.0 and later). This also turns off Firebase Analytics.',
          'Notifications: Turn notifications off in the App under Settings or in your device settings.',
          'Emails: Unsubscribe from optional emails by contacting us at the address below.',
          'Opt-Out of Cookies: Adjust browser settings on the Website (note that some features may not work without cookies).',
        ]),
      ],
    ),
    LegalSection(
      heading: 'Children’s Privacy',
      blocks: [
        LegalParagraph(
          'Better Today is not intended for children under 13. We do not knowingly collect '
          'personal data from anyone under 13. If you believe a child has provided us with '
          'data, please contact us for immediate removal.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Changes to This Policy',
      blocks: [
        LegalParagraph(
          'We may update this Privacy Policy from time to time. The updated version will '
          'include a revised “Last updated” date. For significant changes, we will notify '
          'you via an in-App notice or email.',
        ),
      ],
    ),
    LegalSection(
      heading: 'Contact Us',
      blocks: [
        LegalParagraph(
          'If you have questions about this Privacy Policy or your data, please contact:',
        ),
        LegalParagraph('Foxir Apps'),
        LegalParagraph('Email: foxirapps@gmail.com'),
        LegalParagraph('© 2026 Foxir Apps. All rights reserved.'),
      ],
    ),
  ],
);
