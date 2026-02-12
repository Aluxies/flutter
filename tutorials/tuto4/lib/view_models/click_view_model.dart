import 'package:flutter/cupertino.dart';

class ClickViewModel extends ChangeNotifier {
  // Variable d'état "_clicks"
  var _clicks = 0;
  int get clicks => _clicks;
  void increment() {
    _clicks++;
    // Permet de prévenir que l'état a été modifié
    notifyListeners();
  }
}