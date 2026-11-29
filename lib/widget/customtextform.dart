import 'package:material_ui/material_ui.dart';

class CustomTextForm extends StatelessWidget {
  const CustomTextForm({super.key, required this.controller, this.validator, this.hintText, this.labelText, this.prefixIcon});

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon; 

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30)
        ),
        prefixIcon: Icon(prefixIcon),
        prefixIconColor: Colors.grey,
        hintText: hintText,
        hintStyle: TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 15
        ),
        labelText: labelText,
        labelStyle: TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 15
        )
      ),
    );
  }
}