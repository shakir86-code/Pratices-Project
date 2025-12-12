import 'package:flutter/material.dart';

// class MyClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final Size(:width, :height) = size;
//     Path path = Path();
//     path.lineTo(0, 0);
//     path.lineTo(0, size.height * 0.8);

//     path.quadraticBezierTo(
//       width / 2,
//       height,
//       width,
//       height * 0.8,
//     );
//     path.lineTo(width, 0);
//     path.close();
//     return Path();
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
// class MyClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final Size(:width, :height) = size;
//     Path path = Path();
//     path.lineTo(0, 0);
//     path.lineTo(0, height * 0.8);

//     path.quadraticBezierTo(width / 2, height, width, height * 0.8);
//     path.lineTo(width, 0);
//     path.close();
//     return Path();
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Size(:width, :height) = size;
    Path path = Path();
    path.lineTo(width * 0.25, 0);
    // path.lineTo(0, height * 0.8);

    path.quadraticBezierTo(width * 0.25, height, 0, height * 0.8);
    path.lineTo(width, 0);
    path.lineTo(width, height);
    path.lineTo(0, height);
    path.close();
    return Path();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
