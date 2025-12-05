import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
class favorite_provider extends ChangeNotifier{
  final List<int> _favoritIds=[];
  //Provider.of<WeatherProvider>(context,listen: false).weatherData=weather;
  bool isFavorite(int productId) {
    return _favoritIds.contains(productId);
  }
  void toggleFavorite(int productId) {
    if (isFavorite(productId)) {
      _favoritIds.remove(productId);
    } else {
      _favoritIds.add(productId);
    }
    notifyListeners();
  }
  List<int> get favorites => _favoritIds;

}