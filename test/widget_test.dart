import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:portfolio_app/main.dart';
import 'package:portfolio_app/src/controllers/projects_controller.dart';
import 'package:portfolio_app/src/controllers/shell_controller.dart';
import 'package:portfolio_app/src/screens/contact_screen.dart';
import 'package:portfolio_app/src/screens/message_screen.dart';
import 'package:portfolio_app/src/screens/projects_screen.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

void main() {
  setUp(() {
    Get.reset();
    Get.put(ShellController());
    Get.put(ProjectsController());
  });

  testWidgets('renders home hero and bottom navigation', (tester) async {
    await tester.pumpWidget(const PortfolioApp());

    expect(find.text('Hey, I am'), findsOneWidget);
    expect(find.byIcon(Icons.maps_home_work_sharp), findsOneWidget);
    expect(find.byIcon(Icons.grid_view_outlined), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
  });

  testWidgets('navigates to projects tab', (tester) async {
    await tester.pumpWidget(const PortfolioApp());

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();

    expect(find.text('My Projects'), findsOneWidget);
  });

  testWidgets('follows system appearance', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(
        () => tester.platformDispatcher.clearPlatformBrightnessTestValue());

    await tester.pumpWidget(const PortfolioApp());

    expect(
      Theme.of(tester.element(find.text('Hey, I am'))).brightness,
      Brightness.dark,
    );
  });

  testWidgets('toggles brightness with theme button', (tester) async {
    await tester.pumpWidget(const PortfolioApp());

    await tester.tap(find.byIcon(Icons.dark_mode_rounded));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.text('Hey, I am'))).brightness,
      Brightness.dark,
    );
    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.light_mode_rounded));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.text('Hey, I am'))).brightness,
      Brightness.light,
    );
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
  });

  testWidgets('filters projects by category', (tester) async {
    await tester.pumpWidget(const PortfolioApp());

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();

    final projects = find.byType(ProjectsScreen);
    expect(find.descendant(of: projects, matching: find.text('Phsar121')), findsOneWidget);
    expect(find.descendant(of: projects, matching: find.text('CamLife')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('chip-E-commerce')));
    await tester.pumpAndSettle();
    expect(find.descendant(of: projects, matching: find.text('CamLife')), findsNothing);
    expect(find.descendant(of: projects, matching: find.text('Phsar121')), findsOneWidget);
  });

  testWidgets('composes a message and opens mailto', (tester) async {
    final fake = _FakeUrlLauncher();
    final previous = UrlLauncherPlatform.instance;
    UrlLauncherPlatform.instance = fake;
    addTearDown(() => UrlLauncherPlatform.instance = previous);

    await tester.pumpWidget(const PortfolioApp());

    await tester.tap(find.byIcon(Icons.mail_outline));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ContactScreen), const Offset(0, -160));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Write a Message'));
    await tester.pumpAndSettle();

    Finder field(int i) => find
        .descendant(of: find.byType(MessageScreen), matching: find.byType(TextFormField))
        .at(i);
    await tester.enterText(field(0), 'Jane Doe');
    await tester.enterText(field(1), 'jane@example.com');
    await tester.enterText(
        field(2), 'Hi Ran, I would love to work with you.');
    await tester.pump();

    await tester.tap(find.descendant(
        of: find.byType(MessageScreen), matching: find.text('Send Message')));
    await tester.pumpAndSettle();

    expect(fake.launched, hasLength(1));
    final uri = Uri.parse(fake.launched.single);
    expect(uri.scheme, 'mailto');
    expect(uri.path, 'mrrsamorn2018@gmail.com');
    expect(uri.queryParameters['subject'], 'Portfolio message from Jane Doe');
    expect(uri.queryParameters['body'], contains('jane@example.com'));
    expect(uri.queryParameters['body'],
        contains('Hi Ran, I would love to work with you.'));
  });
}

class _FakeUrlLauncher extends UrlLauncherPlatform {
  final List<String> launched = [];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> canLaunch(String url) async => true;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launched.add(url);
    return true;
  }
}
