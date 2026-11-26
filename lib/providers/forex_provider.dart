import 'package:flutter/foundation.dart';

import '../data/dummy_currencies.dart';
import '../data/edu_tips.dart';
import '../models/currency.dart';

class ForexProvider extends ChangeNotifier {
  final List<Currency> _all = dummyCurrencies;
  final Set<String> _favorites = {};

  String _query = '';
  String _region = 'Semua';
  String _selectedCode = 'USD';
  bool _favoritesOnly = false;
  double _amount = 1;
  int _tipIndex = 0;

  // --- getters ---
  String get selectedRegion => _region;
  String get selectedCode => _selectedCode;
  bool get favoritesOnly => _favoritesOnly;
  int get favoriteCount => _favorites.length;
  String get currentTip => eduTips[_tipIndex];
  int get tipNumber => _tipIndex + 1;
  int get tipTotal => eduTips.length;

  List<String> get regions => ['Semua', ..._all.map((c) => c.region).toSet()];

  Currency get selected => _all.firstWhere((c) => c.code == _selectedCode);
  double get converted => _amount * selected.rateToIdr;

  List<Currency> get filtered {
    final q = _query.toLowerCase().trim();
    return _all.where((c) {
      final matchQuery = q.isEmpty ||
          c.code.toLowerCase().contains(q) ||
          c.name.toLowerCase().contains(q) ||
          c.country.toLowerCase().contains(q);
      final matchRegion = _region == 'Semua' || c.region == _region;
      final matchFav = !_favoritesOnly || _favorites.contains(c.code);
      return matchQuery && matchRegion && matchFav;
    }).toList();
  }

  bool isFavorite(String code) => _favorites.contains(code);

  // --- actions ---
  void toggleFavorite(String code) {
    _favorites.contains(code) ? _favorites.remove(code) : _favorites.add(code);
    notifyListeners();
  }

  void setQuery(String v) {
    _query = v;
    notifyListeners();
  }

  void setRegion(String v) {
    _region = v;
    notifyListeners();
  }

  void toggleFavoritesOnly() {
    _favoritesOnly = !_favoritesOnly;
    notifyListeners();
  }

  void selectCurrency(String code) {
    _selectedCode = code;
    notifyListeners();
  }

  void setAmount(String v) {
    _amount = double.tryParse(v.replaceAll(',', '.')) ?? 0;
    notifyListeners();
  }

  void nextTip() {
    _tipIndex = (_tipIndex + 1) % eduTips.length;
    notifyListeners();
  }
}
