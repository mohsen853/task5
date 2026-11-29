import 'package:material_ui/material_ui.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.title,
    required this.icon,
    this.onTap, required this.trailing,
  });

  final String title;
  final String trailing;
  final IconData icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey),
      ),
      leading: Icon(icon),
      title: Text(title),
      trailing: Text(
        trailing,
        style: TextStyle(
          fontSize: 25, 
          fontWeight: FontWeight.bold),
      ),
      onTap: onTap,
    );
  }
}