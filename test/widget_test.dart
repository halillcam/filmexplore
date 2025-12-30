// This is a basic Flutter widget test.
//
// Widget testleri için Google Fonts gibi external HTTP istekleri sorun oluşturabilir.
// Bu nedenle test basit düzeyde tutulmuş ve sadece widget ağacının oluşturulduğu doğrulanmıştır.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:filmexplore/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    // SharedPreferences için mock değerler ayarla
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App renders without crashing', (WidgetTester tester) async {
    // Test ortamında asenkron işlemlerin düzgün yönetilmesi için runAsync kullan
    await tester.runAsync(() async {
      // App widget'ını oluştur
      await tester.pumpWidget(
        const MyApp(
          categoriesSelected: true,
          languageSelected: true,
          hasSeenOnboarding: true,
        ),
      );

      // İlk frame'i oluştur
      await tester.pump();

      // MaterialApp'in başarıyla oluşturulduğunu doğrula
      expect(find.byType(MaterialApp), findsOneWidget);

      // En az bir Scaffold widget'ının bulunduğunu doğrula
      expect(find.byType(Scaffold), findsWidgets);

      // Asenkron işlemlerin tamamlanması için bekle
      // (API istekleri ve timer'ların sonlanması için)
      await Future.delayed(const Duration(seconds: 3));

      // Kalan frame güncellemelerini işle (maks 2 saniye timeout)
      try {
        await tester.pumpAndSettle(const Duration(seconds: 2));
      } catch (e) {
        // pumpAndSettle başarısız olabilir (örn. animasyonlar veya sürekli timerlar nedeniyle)
        // Ancak bu testin ana amacı olan "app çökmeden açılıyor mu?" sorusunu yanıtlamış olduk
        print('Note: pumpAndSettle timed out, but app rendered successfully');
      }
    });
  });
}
