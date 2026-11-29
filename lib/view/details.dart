import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/favoritemanager.dart';
import 'package:task5/widget/custombutton.dart';
import 'package:task5/widget/customlisttile.dart';

class Details extends StatelessWidget {
  const Details({
    super.key,
    required this.name,
    required this.location,
    required this.price,
    required this.area,
    required this.beds,
    required this.baths,
    required this.image,
  });

  final String name;
  final String location;
  final String price;
  final String area;
  final String beds;
  final String baths;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Details"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              child: Image.network(
                image,
                errorBuilder: (_, __, ___) => Image.asset("images/logo.png"),
              ),
            ),
            CustomListTile(
              title: "Name", 
              icon: Icons.home, 
              trailing: name
            ),
            const SizedBox(height: 10),
            CustomListTile(
              title: "Location", 
              icon: Icons.location_on_outlined, 
              trailing: location
            ),
            const SizedBox(height: 10),
            CustomListTile(
              title: "Price", 
              icon: Icons.monetization_on_outlined, 
              trailing: "${price}\$"
            ),
            const SizedBox(height: 10),
            CustomListTile(
              title: "Area", 
              icon: Icons.area_chart_outlined, 
              trailing: area
            ),
            const SizedBox(height: 10),
            CustomListTile(
              title: "Baths", 
              icon: Icons.wc, 
              trailing: baths
            ),
            const SizedBox(height: 10),
            CustomListTile(
              title: "Beds", 
              icon: Icons.bed_outlined, 
              trailing: beds
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  onPressed: () {}, 
                  title: "Buy"
                ),
                MaterialButton(
                  onPressed: () {
                    FavoriteManager.addToFavorites(this);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Added to favorites!")),
                    );
                  },
                  child: const Icon(
                    Icons.favorite, 
                    size: 40, 
                    color: Colors.red
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}