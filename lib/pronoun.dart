import 'package:flutter/material.dart';

class Pronounpage extends StatefulWidget {
  const Pronounpage({super.key});

  @override
  State<Pronounpage> createState() => _PronounpageState();
}

class _PronounpageState extends State<Pronounpage> {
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
              'Pronoun',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              "A pronoun is used in the place of a noun or phrase. Or Pronouns are words that substitute a noun or another pronoun",
            ),
            Row(
              children: [
                Text(
                  "Examples -  ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text("I,you,he,she,it,who,themselves."),
              ],
            ),
            Text("• This house belongs to us."),
            Text("• I won the race."),
            Text("• The matter is between Olivia and me."),
          ],
        ),
      ),
    );
  }
}
