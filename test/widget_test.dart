// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:recetario/main.dart';
import 'package:recetario/services/favorites_provider.dart';
import 'package:recetario/services/theme_provider.dart';

void main() {
  testWidgets('Recetario shows the splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const RecetarioApp(),
      ),
    );

    expect(find.text('Recetario'), findsOneWidget);
  });
}
