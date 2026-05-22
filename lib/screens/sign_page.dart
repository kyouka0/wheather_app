import 'package:flutter/material.dart';
import 'package:wheather_app/providers/auth_provider.dart';
import 'package:wheather_app/screens/home_page.dart';
import 'package:wheather_app/widgets/textfield.dart';

class SignPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  SignPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = AuthProvider();
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(color: Colors.white)),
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
                controller: name,
                lable: "Name",
                iconn: Icons.person,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextfieldWidget(
                controller: phone,
                lable: "Phone",
                iconn: Icons.phone,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextfieldWidget(
                controller: password,
                lable: "Password",
                iconn: Icons.password,
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.signUp(
                    email.text,
                    password.text,
                    name.text,
                    phone.text,
                  );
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
                "Sign Up",
                style: TextStyle(color: Colors.deepOrangeAccent),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?"),
                TextButton(
                  onPressed: () {
                    // Navigate to the login page
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
