import 'package:flutter/material.dart';
import 'package:flutter_app/earlyyears.dart';
import 'package:flutter_app/gamesscreen.dart';
import 'package:flutter_app/grammer.dart';
import 'package:flutter_app/readingscreen.dart';
import 'package:flutter_app/toolsscreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final _searchController = TextEditingController();
  final List<Map<String, String>> cards = [
    {"image": "assets/images/books.png", "title": "Books"},

    {"image": "assets/images/programming.png", "title": "Programming"},

    {"image": "assets/images/art.png", "title": "Art & Drawing"},
  ];

  final List<Map<String, String>> funbreak = [
    {"image": "assets/images/books.png", "title": "Cartoons"},

    {"image": "assets/images/programming.png", "title": "Music"},

    {"image": "assets/images/art.png", "title": "Stories Time"},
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
                        const Text(
                          "Hi, Ali!",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const CircleAvatar(
                          radius: 18,
                          backgroundImage: AssetImage(
                            "assets/images/imagelogo.jpg",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  spacing: 25,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xffF5ABBC),
                          hintText: "Search, Subject, Topic...",
                          hintStyle: TextStyle(color: Colors.white),
                          prefixIcon: Icon(Icons.search, size: 30),
                          prefixIconColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                      ),
                    ),
                    Icon(Icons.notifications, color: Colors.white, size: 35),
                  ],
                ),
                SizedBox(height: 16),
                _buildCategoryRow(context),
                SizedBox(height: 8),

                Row(
                  children: [
                    Container(
                      height: 130,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.pink.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text(
                          "Featured",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        height: 130,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Updated 2C Code",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "2D Code has been updated with new options for visual coding.",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text("Start Learning"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Browse Subjects",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: funbreak.length,
                    itemBuilder: (context, index) {
                      final card1 = funbreak[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Container(
                          width: 140,
                          decoration: BoxDecoration(
                            // color: Colors.amber,
                            color: Color(0XFFFFD200),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(4, 8, 4, 0),

                                child: Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.asset(
                                      card1["image"]!,
                                      height: 70,
                                      width: 70,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 14),
                              Container(
                                decoration: BoxDecoration(
                                  // borderRadius: BorderRadius.circular(12),
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(12),
                                    bottomRight: Radius.circular(12),
                                  ),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Text(
                                      card1["title"]!,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                // child: Padding(
                                //   padding: const EdgeInsets.only(top: 8),
                                //   child: Align(
                                //     alignment: Alignment.bottomCenter,
                                //     child: Text(
                                //       card["title"]!,
                                //       style: TextStyle(
                                //         fontWeight: FontWeight.bold,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),
                const Text(
                  "Take A Fun Break",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cards.length,
                    itemBuilder: (context, index) {
                      final card = funbreak[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Container(
                          width: 140,
                          decoration: BoxDecoration(
                            // color: Colors.amber,
                            color: Color(0XFFFFD200),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(4, 8, 4, 0),

                                child: Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.asset(
                                      card["image"]!,
                                      height: 70,
                                      width: 70,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 14),
                              Center(
                                child: Text(
                                  card["title"]!,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              // Container(
                              //   decoration: BoxDecoration(
                              //     // borderRadius: BorderRadius.circular(12),
                              //     borderRadius: BorderRadius.only(
                              //       bottomLeft: Radius.circular(12),
                              //       bottomRight: Radius.circular(12),
                              //     ),
                              //     color: Colors.white,
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.only(top: 8),
                              //     child: Align(
                              //       alignment: Alignment.bottomCenter,
                              //       child: Text(
                              // card["title"]!,
                              // style: TextStyle(
                              //   fontWeight: FontWeight.bold,
                              // ),
                              //       ),
                              //     ),
                              //   ),

                              // child: Padding(
                              //   padding: const EdgeInsets.only(top: 8),
                              //   child: Align(
                              //     alignment: Alignment.bottomCenter,
                              //     child: Text(
                              //       card["title"]!,
                              //       style: TextStyle(
                              //         fontWeight: FontWeight.bold,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              // ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildCategoryRow(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Earlyyears()),
          );
        },
        child: Column(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.amber,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Image.asset(
                  "assets/images/year.png",
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // CircleAvatar(
            //   backgroundColor: Color(0xffF87171),
            //   radius: 30,
            //   // backgroundImage: AssetImage("assets/images/year.png"),
            //   foregroundImage: AssetImage("assets/images/year.png",),
            // ),
            SizedBox(height: 8),
            Text('Early Years', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),

      // Column(
      //   children: [
      //     CircleAvatar(
      //       backgroundColor: Color(0xffF87171),
      //       radius: 30,
      //       backgroundImage: AssetImage("assets/images/year.png"),
      //     ),
      //     SizedBox(height: 8),
      //     Text('Early Years', style: TextStyle(color: Colors.white)),
      //   ],
      // ),

      /////////////
      // Column(
      //   children: [
      //     CircleAvatar(
      //       backgroundColor: Color(0xff34D399),
      //       radius: 30,
      //       backgroundImage: AssetImage('assets/images/vipimage.png'),
      //     ),
      //     SizedBox(height: 8),
      //     Text('Tools', style: TextStyle(color: Colors.white)),
      //   ],
      // ),
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Toolsscreen()),
          );
        },
        child: const Column(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xff34D399),
              radius: 30,
              backgroundImage: AssetImage('assets/images/vipimage.png'),
            ),
            SizedBox(height: 8),
            Text('Tools', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),

      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Gamesscreen()),
          );
        },
        child: const Column(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xffFBBF24),
              radius: 30,
              backgroundImage: AssetImage('assets/images/game.png'),
            ),
            SizedBox(height: 8),
            Text('Games', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),

      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Readingscreen()),
          );
        },
        child: const Column(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xffFDE68A),
              radius: 30,
              backgroundImage: AssetImage('assets/images/readingbook.png'),
            ),
            SizedBox(height: 8),
            Text('Reading', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),

      // Column(
      //   children: [
      //     CircleAvatar(
      //       backgroundColor: Color(0xffFBBF24),
      //       radius: 30,
      //       backgroundImage: AssetImage('assets/images/game.png'),
      //     ),
      //     SizedBox(height: 8),
      //     Text('Games', style: TextStyle(color: Colors.white)),
      //   ],
      // ),

      // Column(
      //   children: [
      //     CircleAvatar(
      //       backgroundColor: Color(0xffFDE68A),
      //       radius: 30,
      //       backgroundImage: AssetImage('assets/images/readingbook.png'),
      //     ),
      //     SizedBox(height: 8),
      //     Text('Reading', style: TextStyle(color: Colors.white)),
      //   ],
      // ),
    ],
  );
}
