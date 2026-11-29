import 'package:material_ui/material_ui.dart';
import 'package:task5/controller/authcontroller.dart';
import 'package:task5/view/adminpage.dart';
import 'package:task5/view/homepage.dart';
import 'package:task5/view/signup.dart';
import 'package:task5/widget/custombutton.dart';
import 'package:task5/widget/customtextform.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey();
  final authController = AuthController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formState,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 10),
                  CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage("images/logo.png"),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Login",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Login To Our App To Find A Good Property",
                    style: TextStyle(color: Colors.grey, fontSize: 23),
                  ),
                  SizedBox(height: 20),
                  CustomTextForm(
                    prefixIcon: Icons.email_outlined,
                    controller: emailController,
                    hintText: "Enter Your Email",
                    labelText: "Email",
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return "Can't Be Empty";
                      }
                      if (!val.contains("@")) {
                        return "Invalid Email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  CustomTextForm(
                    prefixIcon: Icons.lock_open_rounded,
                    controller: passwordController,
                    hintText: "Enter Your Password",
                    labelText: "Password",
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return "Can't Be Empty";
                      }
                      if (val.length < 6) {
                        return "Can't Be Less Than 6";
                      }
                      return null;
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forget Password ?",
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CustomButton(
                    title: "Login",
                    onPressed: () async {
                      if (formState.currentState!.validate()) {
                        try {
                          bool isAdmin = await authController.login(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );

                          if (isAdmin) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => AdminPage()),
                            );
                          } else {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => HomePage()),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context,).showSnackBar(
                            SnackBar(content: Text(e.toString())));
                        }
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(child: Divider(thickness: 1)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          "Or",
                          style: TextStyle(fontSize: 20, color: Colors.grey),
                        ),
                      ),
                      Expanded(child: Divider(thickness: 1)),
                    ],
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't Have An Account ? "),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) => SignUp()),
                          );
                        },
                        child: Text(
                          "Register",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}