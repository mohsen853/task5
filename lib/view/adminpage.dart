import 'package:awesome_dialog_plus/awesome_dialog_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/authcontroller.dart';
import 'package:task5/controller/propertycontroller.dart';
import 'package:task5/view/add.dart';
import 'package:task5/view/details.dart';
import 'package:task5/view/login.dart';
import 'package:task5/view/update.dart';
import 'package:task5/view/user.dart';
import 'package:task5/widget/custombutton.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final authController = AuthController();
  final propertyController = PropertyController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < 600) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Admin"), 
          centerTitle: true
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "ِIt Will Be Available For Mobile Soon",
                style: TextStyle(
                  fontSize: 18, 
                  color: Colors.grey
                ),
              ),
              CustomButton(
                onPressed: (){
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context)=>Login())
                  );
                },
                title: "Back To Login"
              )
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => const Add()));
            },
            icon: const Icon(Icons.add_home_work_rounded),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Explore properties",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Browse Properties"),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const AdminPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.supervised_user_circle_rounded),
              title: const Text("Users"),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => UsersPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () async {
                await authController.logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const Login()),
                );
              },
            ),
          ],
        ),
      ),
      body: StreamBuilder(
        stream: propertyController.getProperties(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading properties"));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
            ),
            padding: const EdgeInsets.all(8),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Details(
                        name: data['name'] ?? '',
                        location: data['location'] ?? '',
                        price: data['price'] ?? '',
                        area: data['area'] ?? '',
                        beds: data['beds'] ?? '',
                        baths: data['baths'] ?? '',
                        image: data['image'] ?? '',
                      ),
                    ),
                  );
                },
                child: Card(
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(8),
                        child: Image.network(
                          data['image'] ?? '',
                          width: 140,
                          height: 93,
                          errorBuilder: (_, __, ___) => Image.asset(
                            "images/logo.png",
                            width: 140,
                            height: 93,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(data['name'] ?? ''),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.location_on_outlined),
                                  Text(data['location'] ?? ''),
                                ],
                              ),
                              Text("Price:${data['price'] ?? ''}\$"),
                              Text("Area:${data['area'] ?? ''}"),
                            ],
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          UpdatePage(docId: doc.id, data: data),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.edit),
                                iconSize: 25,
                              ),
                              IconButton(
                                onPressed: () {
                                  AwesomeDialog(
                                    context: context,
                                    dialogType: DialogType.warning,
                                    headerAnimationLoop: false,
                                    animType: AnimType.bottomSlide,
                                    title: 'Delete',
                                    desc: 'Are You Sure ?',
                                    buttonsTextStyle: const TextStyle(
                                      color: Colors.black,
                                    ),
                                    showCloseIcon: true,
                                    btnCancelOnPress: () {},
                                    btnOkOnPress: () async {
                                      await propertyController.deleteProperty(
                                        doc.id,
                                      );
                                    },
                                  ).show();
                                },
                                icon: const Icon(Icons.delete),
                                iconSize: 25,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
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
