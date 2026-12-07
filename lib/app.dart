
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/page/number_generator_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      home: const NumberGeneratorPage(),
    );
  }
}
