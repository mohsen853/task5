import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task5/model/usermodel.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  Future<void> updateUserRole(String userId, bool isAdmin) async {
    await FirebaseFirestore.instance.collection('users').doc(userId).update({
      'isAdmin': isAdmin,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users Management"), centerTitle: true),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text("No users found"));
          }

          final users = snapshot.data!.docs.map((doc) {
            return UserModel.fromMap(
              doc.data() as Map<String, dynamic>,
              docId: doc.id,
            );
          }).toList();

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];

              return Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(user.email),
                  subtitle: Text("UID: ${user.uid}"),
                  trailing: Switch(
                    value: user.isAdmin,
                    onChanged: (newValue) {
                      updateUserRole(user.uid, newValue);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "${user.email} Is ${newValue ? "Admin" : "User"}",
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}