import 'dart:math';
import 'package:flutter/material.dart';

class Dice extends StatefulWidget {
  const Dice({super.key});

  @override
  State<Dice> createState() => _DiceState();
}

class _DiceState extends State<Dice> {
  int diceNumber = 1;
  List<String> diceImages = [
    "assets/images/dice 1.png",
    "assets/images/dice 2.jpg",
    "assets/images/dice 3.png",
    "assets/images/dice 4.png",
    "assets/images/dice 5.png",
    "assets/images/dice 6.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dice Rolling"),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(diceImages[diceNumber - 1], height: 200, width: 200),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
                onPressed: () {
                  setState(() {
                    diceNumber = Random().nextInt(6) + 1;
                  });
                },
                child: Text("Dice Rolling"))
          ],
        ),
      ),
    );
  }
}
