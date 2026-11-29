import 'package:task5/view/details.dart';

class FavoriteManager {
  static List<Details> favorites = [];

  static void addToFavorites(Details property) {
    favorites.add(property);
  }
}