import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/propertycontroller.dart';
import 'package:task5/view/adminpage.dart';
import 'package:task5/widget/custombutton.dart';
import 'package:task5/widget/customtextform.dart';

class UpdatePage extends StatefulWidget {
  final String docId; 
  final Map<String, dynamic> data;

  const UpdatePage({super.key, required this.docId, required this.data});

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  GlobalKey<FormState> formState = GlobalKey();
  late TextEditingController nameController;
  late TextEditingController locationController;
  late TextEditingController priceController;
  late TextEditingController areaController;
  late TextEditingController bedsController;
  late TextEditingController bathsController;
  late TextEditingController imageController;

  final propertyController = PropertyController();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.data['name']);
    locationController = TextEditingController(text: widget.data['location']);
    priceController = TextEditingController(text: widget.data['price']);
    areaController = TextEditingController(text: widget.data['area']);
    bedsController = TextEditingController(text: widget.data['beds']);
    bathsController = TextEditingController(text: widget.data['baths']);
    imageController = TextEditingController(text: widget.data['image']);
  }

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
      appBar: AppBar(title: const Text("Update Property")),
      body: Form(
        key: formState,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  "Edit Property Information",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.home,
                  controller: nameController,
                  hintText: "Enter Name",
                  labelText: "Name",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.location_on_outlined,
                  controller: locationController,
                  hintText: "Enter Location",
                  labelText: "Location",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.monetization_on,
                  controller: priceController,
                  hintText: "Enter Price",
                  labelText: "Price",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.area_chart_outlined,
                  controller: areaController,
                  hintText: "Enter Area",
                  labelText: "Area",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.bed_outlined,
                  controller: bedsController,
                  hintText: "Enter Beds",
                  labelText: "Beds",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.wc,
                  controller: bathsController,
                  hintText: "Enter Baths",
                  labelText: "Baths",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 10),
                CustomTextForm(
                  prefixIcon: Icons.image_outlined,
                  controller: imageController,
                  hintText: "Enter Image Url",
                  labelText: "Image Url",
                  validator: (val) =>
                      val == null || val.isEmpty ? "Can't Be Empty" : null,
                ),
                const SizedBox(height: 15),
                CustomButton(
                  onPressed: () async {
                    if (formState.currentState!.validate()) {
                      await propertyController.updateProperty(widget.docId, {
                        'name': nameController.text,
                        'location': locationController.text,
                        'price': priceController.text,
                        'area': areaController.text,
                        'beds': bedsController.text,
                        'baths': bathsController.text,
                        'image': imageController.text,
                        'updatedAt': FieldValue.serverTimestamp(),
                      });
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => AdminPage()),
                      );
                    }
                  },
                  title: "Update",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}