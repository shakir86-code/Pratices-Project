import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [

Center(
  child: Container(width: 200,height: 200,color: Colors.blue,
  child: Text("Home Page"),),
)
        ],
      ));
  }
}
