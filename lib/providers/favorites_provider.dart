import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _codes = {};

  int get count => _codes.length;

  List<String> get codes => _codes.toList();

  bool isFavorite(String code) => _codes.contains(code);

  void toggle(String code) {
    if (!_codes.remove(code)) _codes.add(code);
    notifyListeners();
  }
}
