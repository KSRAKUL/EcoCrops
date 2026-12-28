import 'package:crop_compass/app.dart';
import 'package:crop_compass/data/models/district.dart';
import 'package:crop_compass/data/repositories/district_repository.dart';
import 'package:crop_compass/data/services/weather_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

late List<District> _districts;

/// Serves the real dataset, read once, because `rootBundle` futures do not
/// carry over between widget tests.
class _LoadedDistricts extends DistrictRepository {
  @override
  Future<List<District>> load() async => _districts;
}

/// Opens the app and waits for the district grid. Weather has no API key, so
/// it uses the offline path.
Future<void> openHome(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    EcoCropsApp(
      districts: _LoadedDistricts(),
      weather: WeatherService(apiKey: ''),
    ),
  );
  expect(find.text('ECO CROPS'), findsOneWidget);
  expect(find.text('Your Farming Companion'), findsOneWidget);
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

Future<void> openDistrict(WidgetTester tester, String name) async {
  await tester.enterText(find.byType(TextField).first, name.toLowerCase());
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text(name));
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getCenter(find.text(name)));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    _districts = await DistrictRepository().load();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('splash leads to the district grid', (tester) async {
    await openHome(tester);
    expect(find.text('Choose Your District'), findsOneWidget);
    expect(find.text('38 available'), findsOneWidget);
  });

  testWidgets('search finds districts by name and by crop', (tester) async {
    await openHome(tester);
    final search = find.byType(TextField).first;
    await tester.enterText(search, 'coimbatore');
    await tester.pumpAndSettle();
    expect(find.text('1 available'), findsOneWidget);

    await tester.enterText(search, 'cardamom');
    await tester.pumpAndSettle();
    expect(find.text('KANYAKUMARI'), findsOneWidget);

    await tester.enterText(search, 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No matching district or crop.'), findsOneWidget);
  });

  testWidgets('district page opens weather for that district', (tester) async {
    await openHome(tester);
    await openDistrict(tester, 'TIRUPUR');
    expect(find.text('Kharif'), findsOneWidget);

    await tester.tap(find.byTooltip('Check Weather'));
    await tester.pumpAndSettle();
    expect(find.text('28°C'), findsOneWidget);
    expect(find.textContaining('seasonal averages'), findsOneWidget);
  });

  testWidgets('quiz progress survives switching tabs', (tester) async {
    await openHome(tester);
    await tester.tap(find.byIcon(Icons.school_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Quiz'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kharif').last);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Next Question'));
    await tester.pumpAndSettle();
    expect(find.text('Score: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.cloud_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.school_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Question 2/10'), findsOneWidget);
  });
}
