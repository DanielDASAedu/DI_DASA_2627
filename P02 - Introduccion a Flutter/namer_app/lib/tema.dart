import 'package:material_ui/material_ui.dart';

class Tema {
  Color semilla;
  late ColorScheme esquema;



  Tema(this.semilla) {
    esquema = ColorScheme.fromSeed(seedColor: semilla);
  }

  ThemeData getTema(){
    return ThemeData(colorScheme: esquema);
  }

}