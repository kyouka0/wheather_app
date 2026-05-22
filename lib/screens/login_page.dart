import 'package:flutter/material.dart';
import 'package:wheather_app/providers/auth_provider.dart';
import 'package:wheather_app/screens/home_page.dart';
import 'package:wheather_app/screens/sign_page.dart';
import 'package:wheather_app/widgets/textfield.dart';

class LoginPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = AuthProvider();
    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextfieldWidget(
                controller: email,
                lable: "Email",
                iconn: Icons.email,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextfieldWidget(
                controller: password,
                lable: "pass",
                iconn: Icons.password,
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.login(email.text, password.text);
                  if (provider.model?.status == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(provider.model!.message)),
                    );
                  }
                }
              },
              child: Text(
                "Login",
                style: TextStyle(color: Colors.deepOrangeAccent),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignPage()),
                    );
                  },
                  child: Text("Sign Up"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
