import 'package:flutter/material.dart';
import 'package:flutter_app/clipper.dart';

class Loginscreen1 extends StatefulWidget {
  const Loginscreen1({super.key});

  @override
  State<Loginscreen1> createState() => _Loginscreen1State();
}

class _Loginscreen1State extends State<Loginscreen1> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ClipPath(
            clipper: MyClipper(),
            child: Container(
              height: 400,
              width: 400,
              color: Colors.green,

              // child: Text(
              //   "Hey! \n LOGIN NOW",
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ),
          ),

          // const SizedBox(height: 22),

          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 23),
          //   child: TextFormField(
          //     controller: _emailController,
          //     decoration: InputDecoration(
          //       filled: true,
          //       fillColor: Colors.white,
          //       labelText: "Email",
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(10),
          //       ),
          //     ),
          //   ),
          // ),

          //   const SizedBox(height: 22),

          //   Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 23),
          //     child: TextFormField(
          //       controller: _passwordController,
          //       decoration: InputDecoration(
          //         filled: true,
          //         fillColor: Colors.white,
          //         labelText: "Password",
          //         suffixIcon: Icon(Icons.visibility_off),
          //         border: OutlineInputBorder(
          //           borderRadius: BorderRadius.circular(10),
          //         ),
          //       ),
          //     ),
          //   ),

          //   const SizedBox(height: 22),

          //   ElevatedButton(
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: Colors.pink,
          //       foregroundColor: Colors.white,
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(12),
          //       ),
          //       padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 20),
          //     ),
          //     onPressed: () {},
          //     child: const Text('Login', style: TextStyle(fontSize: 18)),
          //   ),

          //   TextButton(onPressed: () {}, child: const Text("Forget Password?")),
        ],
      ),
    );
  }
}
