import 'package:flutter/material.dart';

class Readingscreen extends StatefulWidget {
  const Readingscreen({super.key});

  @override
  State<Readingscreen> createState() => _ReadingscreenState();
}

class _ReadingscreenState extends State<Readingscreen> {
  final List<Map<String, String>> games = [
    {"title": "Drawing Pad", "image": "assets/images/games.png"},
    {"title": "Voice Recorder", "image": "assets/images/recorder.png"},
    {"title": "Whiteboard Notes", "image": "assets/images/notes.png"},
    {"title": "Flash Card", "image": "assets/images/flashcard.png"},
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
            // colors: [Color(0xFF5D2EEA), Color(0xFFFF80AB), Colors.purple],
            colors: [Color(0xFF4614D2), Color(0xFF874CCB), Color(0xffDF98BF)],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                          icon: Icon(
                            Icons.search,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
                        // const SizedBox(width: 10),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.notifications,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                // Center(
                //   child: ClipOval(
                //     child: Image.asset(
                //       "assets/images/readingbooks.png",
                //       height: 170,
                //       width: 170,
                //     ),
                //   ),
                // ),
                Column(
                  children: [
                    Center(
                      child: ClipOval(
                        child: Image.asset(
                          "assets/images/readingbooks.png",
                          height: 180,
                          width: 180,
                        ),
                      ),
                    ),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: "Discover  ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(
                              text: "Stories  ",
                              style: TextStyle(color: Colors.amber),
                              children: [
                                TextSpan(
                                  text: "& \n Word Games",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      "Read, Explore and grow your vocabulary",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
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
