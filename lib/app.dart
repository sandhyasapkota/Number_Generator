import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/game_screen_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamaeScreenPage(),
    );
  }
}
