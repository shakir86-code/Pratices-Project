import 'package:flutter/material.dart';
import 'package:flutter_app/noun.dart';
import 'package:flutter_app/pronoun.dart';

class Grammer extends StatefulWidget {
  const Grammer({super.key});

  @override
  State<Grammer> createState() => _GrammerState();
}

class _GrammerState extends State<Grammer> {
  final List<Map<String, String>> grammarItems = [
    {"title": "Noun", "image": "assets/images/nounimage.jpg"},
    {"title": "Pronoun", "image": "assets/images/pronounimage.jpeg"},
    {"title": "Verbs", "image": "assets/verbs.png"},
    {"title": "Adjectives", "image": "assets/adjectives.png"},
    {"title": "Adverbs", "image": "assets/adverbs.png"},
    {"title": "Prepositions", "image": "assets/prepositions.png"},
    {"title": "Conjunctions", "image": "assets/conjunctions.png"},
    {"title": "Interjections", "image": "assets/interjection.png"},
  ];

  final List<Widget> pages = [
    Nounpage(),
    Pronounpage(),
    // VerbPage(),
    // AdjectivePage(),
    // AdverbPage(),
    // PrepositionPage(),
    // ConjunctionPage(),
    // InterjectionPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      // backgroundColor: Colors.pink,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        title: RichText(
          text: TextSpan(
            text: "ENGLISH ",
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: "GRAMMAR",
                style: TextStyle(color: Colors.blue),
              ),
            ],
            
          ),
        ),
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: grammarItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 1.5,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => DetailPage(
                //       title: grammarItems[index]["title"]!,
                //       imagePath: grammarItems[index]["image"]!,
                //     ),
                //   ),
                // );

                if (index < pages.length) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => pages[index]),
                  );
                }
              },
              child: GrammarCard(
                title: grammarItems[index]["title"]!,
                imagePath: grammarItems[index]["image"]!,
              ),
            );
          },
        ),
      ),
    );
  }
}

class GrammarCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const GrammarCard({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 2, spreadRadius: 2),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image.asset(imagePath, height: 80),
          CircleAvatar(radius: 55, backgroundImage: AssetImage(imagePath)),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
