import 'package:flutter/material.dart';
import 'package:flutter_app/clipper.dart';

class Clipperscreen extends StatefulWidget {
  const Clipperscreen({super.key});

  @override
  State<Clipperscreen> createState() => _ClipperscreenState();
}

class _ClipperscreenState extends State<Clipperscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [
ClipPath(clipper: MyClipper(),

child: Container(color: Colors.red,height: 100,width: 100,),)
      ],));
  }
}
