import 'package:material_ui/material_ui.dart';
import 'package:namer_app/my_app_state.dart';
import 'package:namer_app/my_home_page.dart';
import 'package:namer_app/tema.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static Color colorBase = Colors.orange;
  static Tema miTema = Tema(colorBase);

  @override
  Widget build(BuildContext context) {
    
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: miTema.getTema(),
        home: MyHomePage(),
      ),
    );
  }

}
