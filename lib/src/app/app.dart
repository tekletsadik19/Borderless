import 'package:borderless/src/app/router/app_router.dart';
import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

class BorderlessApp extends StatelessWidget {
  const BorderlessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Borderless',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
