import 'package:material_ui/material_ui.dart';
import 'package:new_app_travio/pages/splash_screen_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travio',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Poppins'),
      home: const SplashScreen(),
    );
  }
}
