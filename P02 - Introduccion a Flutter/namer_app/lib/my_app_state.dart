import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';

class MyAppState extends ChangeNotifier {
  var current = WordPair.random();

  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }
}