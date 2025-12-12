import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_app/loginscreen.dart';

class Rigester extends StatefulWidget {
  const Rigester({super.key});

  @override
  State<Rigester> createState() => _RigesterState();
}

class _RigesterState extends State<Rigester> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFD0BC99),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    filled: true,
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  // keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),

                // TextFormField(
                //   controller: _emailController,
                //   decoration: InputDecoration(
                //     filled: true,
                //     fillColor: Colors.grey,
                //     hintText: "Email",
                //     suffixIcon: Icon(Icons.email),
                //   ),
                // ),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    filled: true,
                    // fillColor: Colors.grey,
                    labelText: "Password",
                    // hintText: "Password",
                    // suffixIcon: Icon(Icons.password),
                    prefixIcon: Icon(Icons.password),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 130,
                    ),
                  ),

                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        (context),
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    }

                    _auth.createUserWithEmailAndPassword(
                      email: _emailController.text.trim(),
                      password: _passwordController.text.trim(),
                    );
                  },
                  child: Text("Signup", style: TextStyle(color: Colors.purple)),
                ),

                Row(
                  children: [
                    Expanded(
                      child: Divider(thickness: 0.8, color: Colors.black),
                    ),
                    Text('OR'),
                    Expanded(child: Divider(color: Colors.black)),
                  ],
                ),
                // ElevatedButton(
                //   onPressed: () {
                //     _auth.signOut();
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(builder: (context) => Home()),
                //     );
                //   },
                //   child: Text("Signout"),
                // ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Loginscreen()),
                    );
                  },
                  child: Text("Login"),
                ),

                // ElevatedButton(
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: Colors.white,
                //     foregroundColor: Colors.black,
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     padding: EdgeInsets.symmetric(
                //       vertical: 20,
                //       horizontal: 100,
                //     ),
                //   ),
                //   onPressed: () {},
                // child: Row(
                //   mainAxisSize: MainAxisSize.min,
                //   children: [
                //     CircleAvatar(
                //       radius: 20,
                //       backgroundImage: AssetImage('assets/images/'),
                //     ),
                //     Text('Continue with Google'),
                //   ],
                // ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
