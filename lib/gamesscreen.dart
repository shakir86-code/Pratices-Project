// import 'package:flutter/material.dart';

// class Gamesscreen extends StatefulWidget {
//   const Gamesscreen({super.key});

//   @override
//   State<Gamesscreen> createState() => _GamesscreenState();
// }

// class _GamesscreenState extends State<Gamesscreen> {
//   final List<Map<String, String>> games = [
//     {"title": "Matching Games", "image": "assets/images/games.png"},
//     {"title": "Memory Games", "image": "assets/images/memorygames.png"},
//     {"title": "Puzzle Builder", "image": "assets/puzzlegame.png"},
//     {"title": "Word Scramble", "image": "assets/adjectives.png"},
//   ];

//   final List<Color> imageBgColors = [
//     Colors.redAccent,
//     Colors.blueAccent,
//     Colors.green,
//     Colors.orangeAccent,
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             // colors: [Color(0xFF5D2EEA), Color(0xFFFF80AB), Colors.purple],
//             colors: [Color(0xFF4614D2), Color(0xFF874CCB), Color(0xffDF98BF)],

//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       "LOGO",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         IconButton(
//                           onPressed: () {},
//                           icon: Icon(
//                             Icons.search,
//                             color: Colors.white,
//                             size: 35,
//                           ),
//                         ),
//                         // const SizedBox(width: 10),
//                         IconButton(
//                           onPressed: () {},
//                           icon: Icon(
//                             Icons.notifications,
//                             color: Colors.white,
//                             size: 35,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),

//                 IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(
//                     Icons.arrow_back_outlined,
//                     color: Colors.white,
//                     size: 28,
//                   ),
//                 ),

//                 Center(
//                   child: RichText(
//                     textAlign: TextAlign.center,
//                     text: TextSpan(
//                       text: "Learn  ",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       children: [
//                         TextSpan(
//                           text: "Through  ",
//                           style: TextStyle(color: Colors.amber),
//                           children: [
//                             TextSpan(
//                               text: "Play",
//                               style: TextStyle(color: Colors.white),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 GridView.builder(
//                   itemCount: games.length,
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     mainAxisSpacing: 15,
//                     crossAxisSpacing: 15,
//                     childAspectRatio: 1.8,
//                   ),
//                   itemBuilder: (context, index) {
//                     final gametype = games[index];
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 8),
//                       child: Container(
//                         width: 140,
//                         decoration: BoxDecoration(
//                           // color: Colors.amber,
//                           color: Color(0XFFFFD200),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.fromLTRB(4, 8, 4, 0),

//                               child: Center(
//                                 child: Container(
//                                   height: 70,
//                                   width: 70,
//                                   decoration: BoxDecoration(
//                                     color:
//                                         imageBgColors[index],
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   padding: EdgeInsets.all(6),
//                                   child: ClipRRect(
//                                     borderRadius: BorderRadius.circular(8),
//                                     child: Image.asset(
//                                       gametype["image"]!,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),

//                                 // child: ClipRRect(
//                                 //   borderRadius: BorderRadius.vertical(
//                                 //     top: Radius.circular(12),
//                                 //   ),
//                                 //   child: Image.asset(
//                                 //     gametype["image"]!,
//                                 //     height: 70,
//                                 //     width: 70,
//                                 //     fit: BoxFit.fill,
//                                 //   ),
//                                 // ),
//                               ),
//                             ),
//                             SizedBox(height: 14),
//                             Container(
//                               decoration: BoxDecoration(
//                                 // borderRadius: BorderRadius.circular(12),
//                                 borderRadius: BorderRadius.only(
//                                   bottomLeft: Radius.circular(12),
//                                   bottomRight: Radius.circular(12),
//                                 ),
//                                 color: Colors.white,
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 8),
//                                 child: Align(
//                                   alignment: Alignment.bottomCenter,
//                                   child: Text(
//                                     gametype["title"]!,
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               // child: Padding(
//                               //   padding: const EdgeInsets.only(top: 8),
//                               //   child: Align(
//                               //     alignment: Alignment.bottomCenter,
//                               //     child: Text(
//                               //       card["title"]!,
//                               //       style: TextStyle(
//                               //         fontWeight: FontWeight.bold,
//                               //       ),
//                               //     ),
//                               //   ),
//                               // ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class Gamesscreen extends StatefulWidget {
  const Gamesscreen({super.key});

  @override
  State<Gamesscreen> createState() => _GamesscreenState();
}

class _GamesscreenState extends State<Gamesscreen> {
  final List<Map<String, String>> games = [
    {"title": "Matching Games", "image": "assets/images/games.png"},
    {"title": "Memory Games", "image": "assets/images/memorygames.png"},
    {"title": "Puzzle Builder", "image": "assets/images/puzzlegame.png"},
    {"title": "Word Scramble", "image": "assets/images/games.png"},
  ];

  final List<Color> imageBgColors = [
    Colors.redAccent,
    Colors.blueAccent,
    Colors.green,
    Colors.orangeAccent,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4614D2), Color(0xFF874CCB), Color(0xffDF98BF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row - Logo + Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "LOGO",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.search,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.notifications,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Back Button
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                ),

                // Heading
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      text: "Learn  ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: "Through  ",
                          style: TextStyle(color: Colors.amber),
                          children: [
                            TextSpan(
                              text: "Play",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Game Grid
                GridView.builder(
                  itemCount: games.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    // childAspectRatio: 0.95,
                    childAspectRatio: 1.8,
                  ),
                  itemBuilder: (context, index) {
                    final game = games[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: imageBgColors[index], // full card color
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          // TOP IMAGE AREA
                          Expanded(
                            flex: 2,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: imageBgColors[index],
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    game["image"]!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // BOTTOM TEXT AREA
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(15),
                                  bottomRight: Radius.circular(15),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  game["title"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
