import 'package:dogsquad/view/screens/user%20flow/splash_screen.dart';
import 'package:flutter/material.dart';

import 'view/exports/exports_all.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      builder: (context, child) {
        return GetMaterialApp(
          useInheritedMediaQuery: true,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            bottomSheetTheme:
                const BottomSheetThemeData(backgroundColor: Colors.transparent),
            useMaterial3: true,
            fontFamily: "Rounded Mplus 1c",
            textSelectionTheme: const TextSelectionThemeData(
              selectionHandleColor: themeColor2,
              cursorColor: themeColor,
            ),
          ),
          home: const SegregationScreen(),
        );
      },
    );
  }
}
