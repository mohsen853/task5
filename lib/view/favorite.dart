import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/favoritemanager.dart';
import 'package:task5/widget/customlisttile.dart';

class Favorite extends StatelessWidget {
  const Favorite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: FavoriteManager.favorites.length,
          itemBuilder: (context, index) {
            final property = FavoriteManager.favorites[index];
            return CustomListTile(
              title: property.name,
              icon: Icons.home,
              trailing: property.location,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => property),
                );
              },
            );
          },
        ),
      ),
    );
  }
}