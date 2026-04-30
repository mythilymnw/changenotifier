import 'package:flutter/material.dart';

class CatProvider extends ChangeNotifier {
  String _name = "Tom";

  String get name => _name;

  void changeName(String newName) {
    _name = newName;
    notifyListeners();
  }
}