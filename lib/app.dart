import "package:flutter/material.dart";

import "configs/theme.dart";
import "screens/home_page.dart";

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Joke Generator",
    themeMode: ThemeMode.light,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: const HomePage(),
  );
}
