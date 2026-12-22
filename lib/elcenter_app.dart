import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/routing/app_router.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart' hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class ElcenterApp extends StatelessWidget {
  const ElcenterApp({super.key});


  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: Size(390, 884),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RouteNames.roleSelectionScreen,
        onGenerateRoute: AppRouter.ongenerateRoute,


        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        locale: Locale("ar"),
        supportedLocales: [Locale("en"), Locale("ar")],
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          AppLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
      ),
    );
  }
}