import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/propertycontroller.dart';
import 'package:task5/view/adminpage.dart';
import 'package:task5/widget/custombutton.dart';
import 'package:task5/widget/customtextform.dart';

class Add extends StatefulWidget {
  const Add({super.key});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  GlobalKey<FormState> formState = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController areaController = TextEditingController();
  TextEditingController bedsController = TextEditingController();
  TextEditingController bathsController = TextEditingController();
  TextEditingController imageController = TextEditingController();
  final propertyController = PropertyController();

  @override
  void dispose() {
    nameController.dispose();
    locationController.dispose();
    priceController.dispose();
    areaController.dispose();
    bedsController.dispose();
    bathsController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Property")),
      body: Form(
        key: formState,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Enter Information About Property",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.home,
                  controller: nameController,
                  hintText: "Enter Name",
                  labelText: "Name",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.location_on_outlined,
                  controller: locationController,
                  hintText: "Enter Location",
                  labelText: "Location",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.monetization_on,
                  controller: priceController,
                  hintText: "Enter Price",
                  labelText: "Price",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.area_chart_outlined,
                  controller: areaController,
                  hintText: "Enter Area",
                  labelText: "Area",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.bed_outlined,
                  controller: bedsController,
                  hintText: "Enter Beds",
                  labelText: "Beds",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.wc,
                  controller: bathsController,
                  hintText: "Enter Baths",
                  labelText: "Baths",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.image_outlined,
                  controller: imageController,
                  hintText: "Enter Image Url",
                  labelText: "Image Url",
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Can't Be Empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                CustomButton(
                  onPressed: () async {
                    if (formState.currentState!.validate()) {
                      await propertyController.addProperty({
                        'name': nameController.text,
                        'location': locationController.text,
                        'price': priceController.text,
                        'area': areaController.text,
                        'beds': bedsController.text,
                        'baths': bathsController.text,
                        'image': imageController.text,
                        'createdAt': FieldValue.serverTimestamp(),
                      });
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => AdminPage()),
                      );
                    }
                  },
                  title: "Add",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}