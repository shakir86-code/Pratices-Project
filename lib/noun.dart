import 'package:flutter/material.dart';

class Nounpage extends StatefulWidget {
  const Nounpage({super.key});

  @override
  State<Nounpage> createState() => _NounpageState();
}

class _NounpageState extends State<Nounpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [
            Text(
              'Noun',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              "A noun is a word used to refer to people, animals, objects, substances, states,events, ideas, and feelings. A noun function as a subject or object of a verb and can be modified by an adjective.",
            ),
            Row(
              children: [
                Text(
                  "Examples -  ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text("John, lion, table, freedom,love"),
              ],
            ),
            Text("I live in United States of America."),
            Text("Emma is my sister."),
            Text("I love to play my cat."),
          ],
        ),
      ),
    );
  }
}
