import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drugsfree/main.dart';

void main() {
  testWidgets('Drug Free App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Verify that the app title is displayed
    expect(find.text('Drug Free Tamil Nadu'), findsOneWidget);
    
    // Verify that the Tamil slogan is displayed
    expect(find.text('போதை பொருட்கள் எனக்கு வேண்டாம்'), findsOneWidget);
    expect(find.text('நமக்கு வேண்டாம்'), findsOneWidget);
    
    // Verify that the action cards are displayed
    expect(find.text('Make a Complaint'), findsOneWidget);
    expect(find.text('Know Complaint Status'), findsOneWidget);
    
    // Verify that contact information is displayed
    expect(find.text('Toll Free: 10581'), findsOneWidget);
    expect(find.text('WhatsApp: +919498410581'), findsOneWidget);
  });

  testWidgets('Navigate to Complaint Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Find and tap the 'Make a Complaint' card
    final complaintCard = find.text('Make a Complaint');
    expect(complaintCard, findsOneWidget);
    
    await tester.tap(complaintCard);
    await tester.pumpAndSettle();

    // Verify that we navigated to the Complaint Screen
    expect(find.text('Post a Complaint'), findsOneWidget);
    expect(find.text('Your Name'), findsOneWidget);
    expect(find.text('City / நகரம்'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget);
  });

  testWidgets('Navigate to Complaint Status Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Find and tap the 'Know Complaint Status' card
    final statusCard = find.text('Know Complaint Status');
    expect(statusCard, findsOneWidget);
    
    await tester.tap(statusCard);
    await tester.pumpAndSettle();

    // Verify that we navigated to the Complaint Status Screen
    expect(find.text('Know Complaint Status'), findsOneWidget);
    expect(find.text('Reference ID / குறிப்பு ஐடி'), findsOneWidget);
    expect(find.text('Track Complaint'), findsOneWidget);
  });

  testWidgets('Complaint Form Validation', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Navigate to Complaint Screen
    await tester.tap(find.text('Make a Complaint'));
    await tester.pumpAndSettle();

    // Try to submit without filling any fields
    await tester.tap(find.text('Submit'));
    await tester.pump();

    // Verify validation errors are shown
    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your city'), findsOneWidget);
    expect(find.text('Please select a drug type'), findsOneWidget);
    expect(find.text('Please select a tip type'), findsOneWidget);
    expect(find.text('Please enter a description'), findsOneWidget);
    expect(find.text('Please enter the incident address'), findsOneWidget);
  });

  testWidgets('Reset button clears form fields', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Navigate to Complaint Screen
    await tester.tap(find.text('Make a Complaint'));
    await tester.pumpAndSettle();

    // Fill in some text fields
    await tester.enterText(find.byType(TextField).first, 'John Doe');
    await tester.enterText(find.byType(TextField).at(1), 'Chennai');
    
    // Tap Reset button
    await tester.tap(find.text('Reset'));
    await tester.pump();

    // Verify the reset was triggered
    expect(find.text('Form has been reset'), findsOneWidget);
  });

  testWidgets('Track complaint with valid reference ID', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Navigate to Complaint Status Screen
    await tester.tap(find.text('Know Complaint Status'));
    await tester.pumpAndSettle();

    // Enter a valid reference ID
    await tester.enterText(
      find.byType(TextField),
      'REF12345',
    );
    
    // Tap Track button
    await tester.tap(find.text('Track Complaint'));
    await tester.pumpAndSettle();

    // Verify complaint details are displayed
    expect(find.text('Under Investigation'), findsOneWidget);
    expect(find.text('Reference ID'), findsOneWidget);
    expect(find.text('REF12345'), findsOneWidget);
    expect(find.text('Chennai'), findsOneWidget);
  });

  testWidgets('Track complaint with invalid reference ID', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DrugFreeApp());

    // Navigate to Complaint Status Screen
    await tester.tap(find.text('Know Complaint Status'));
    await tester.pumpAndSettle();

    // Enter an invalid reference ID
    await tester.enterText(
      find.byType(TextField),
      'INVALID123',
    );
    
    // Tap Track button
    await tester.tap(find.text('Track Complaint'));
    await tester.pumpAndSettle();

    // Verify error message is shown
    expect(
      find.text('Complaint not found. Please check your Reference ID.'),
      findsOneWidget,
    );
  });
}