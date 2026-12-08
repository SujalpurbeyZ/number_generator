
import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/pages/numbers_generator_game_page.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const  NumberGeneratorPage());
  }
}
