import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pages_demo/main.dart';

void main() {
  testWidgets('App supports synced navigation, theming, and contact form',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Home page & gallery chip interaction.
    expect(find.text('Home Page'), findsOneWidget);
    expect(find.text('Featured Nature Showcase'), findsOneWidget);

    await tester.tap(find.text('Architecture'));
    await tester.pumpAndSettle();
    expect(find.text('Featured Architecture Showcase'), findsOneWidget);

    // Navigate Home -> About.
    final goToAbout = find.text('Go to About Page');
    await tester.ensureVisible(goToAbout);
    await tester.pumpAndSettle();
    await tester.tap(goToAbout);
    await tester.pumpAndSettle();

    expect(find.text('About Page'), findsOneWidget);

    // Toggle Dark theme from About page SegmentedButton.
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);

    // Expand FAQ item.
    final faq = find.text('How does adaptive layout work?');
    await tester.ensureVisible(faq);
    await tester.pumpAndSettle();
    await tester.tap(faq);
    await tester.pumpAndSettle();
    expect(
      find.textContaining('MainShell uses LayoutBuilder'),
      findsOneWidget,
    );

    // Navigate About -> Contact.
    final goToContact = find.text('Go to Contact Page');
    await tester.ensureVisible(goToContact);
    await tester.pumpAndSettle();
    await tester.tap(goToContact);
    await tester.pumpAndSettle();

    expect(find.text('Contact Page'), findsOneWidget);
    expect(find.text('hello@example.com'), findsOneWidget);

    // Submit a message in the Contact form.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Your Name'),
      'Ahmed',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'ahmed@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Message'),
      'Testing the upgraded contact form.',
    );

    final sendButton = find.text('Send Message');
    await tester.ensureVisible(sendButton);
    await tester.pumpAndSettle();
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    expect(find.text('Ahmed'), findsOneWidget);
    expect(find.text('Testing the upgraded contact form.'), findsOneWidget);

    // Navigate back to Home via navigation destination label.
    await tester.tap(find.text('Home').first);
    await tester.pumpAndSettle();
    expect(find.text('Home Page'), findsOneWidget);
  });
}
