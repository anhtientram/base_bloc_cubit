import 'package:{{project_name.snakeCase()}}/core/themes/app_theme.dart';
import 'package:{{project_name.snakeCase()}}/data/repositories/sample/sample_demo_repository.dart';
import 'package:{{project_name.snakeCase()}}/domains/usecases/sample/create_sample_item_usecase.dart';
import 'package:{{project_name.snakeCase()}}/domains/usecases/sample/get_sample_items_usecase.dart';
import 'package:{{project_name.snakeCase()}}/l10n/gen/l10n.dart';
import 'package:{{project_name.snakeCase()}}/presentations/pages/sample/sample_screen.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('SampleScreen loads demo item and creates a new item', (
    WidgetTester tester,
  ) async {
    final repository = SampleDemoRepository();

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) => MaterialApp(
          theme: AppTheme.lightTheme,
          locale: const Locale('vi'),
          localizationsDelegates: const [
            AppLocalization.delegate,
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalization.delegate.supportedLocales,
          home: SampleScreen(
            getSampleItems: GetSampleItemsUseCase(repository),
            createSampleItem: CreateSampleItemUseCase(repository),
            environmentName: 'TEST',
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Mục mẫu đầu tiên'), findsOneWidget);
    expect(find.text('Môi trường API: TEST'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Mục kiểm thử mới');
    await tester.tap(find.text('Lưu'));
    await tester.pumpAndSettle();

    expect(find.text('Mục kiểm thử mới'), findsOneWidget);
  });
}
