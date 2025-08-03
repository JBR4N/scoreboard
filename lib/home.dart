import 'dart:ffi';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:scoreboard/widgets/digital_Text.dart';
import 'package:scoreboard/widgets/score_Buttons.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  String timerDisplay = "10:00";
  String Home = "HOME";
  String Away = "AWAY";
  int homeScore = 0;
  int awayScore = 0;
  int homeFouls = 0;
  int awayFouls = 0;
  int homeTimeouts = 0;
  int awayTimeouts = 0;
  TextEditingController _homeTeam = TextEditingController();
  TextEditingController _awayTeam = TextEditingController();
  final TextEditingController _timerController = TextEditingController(
    text: "10:00",
  );

  void updateScore(String team, int points) {
    setState(() {
      if (team == 'home') {
        homeScore = (homeScore + points).clamp(0, double.infinity).toInt();
      } else if (team == 'away') {
        awayScore = (awayScore + points).clamp(0, double.infinity).toInt();
      }
    });
  }

  void showPlayerFormDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            width: 500,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Edit Scoreboard", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _homeTeam,
                    decoration: InputDecoration(labelText: "Home Team"),
                    validator: (value) =>
                        value == null || value.isEmpty ? "Required" : null,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _awayTeam,
                    decoration: InputDecoration(labelText: "Away Team"),
                    validator: (value) =>
                        value == null || value.isEmpty ? "Required" : null,
                  ),

                  TextFormField(
                    controller: _timerController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Game Timer (MM:SS)",
                      hintText: "10:00",
                      suffixIcon: Icon(Icons.timer),
                    ),
                    validator: (value) {
                      final regex = RegExp(r'^\d{1,2}:\d{2}$');
                      if (value == null || !regex.hasMatch(value)) {
                        return "Enter time as MM:SS";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              Home = _homeTeam.text.trim();
                              Away = _awayTeam.text.trim();
                              timerDisplay = _timerController.text.trim();
                            });
                            Navigator.pop(context);
                          }
                        },
                        child: Text("Save"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.black, // Optional
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.sports_basketball, size: 30),
            Text("Scoreboard"),
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () => showPlayerFormDialog(context),
            ),
          ],
        ),
      ),
      body: Center(
        child: FittedBox(
          fit: BoxFit.contain, // Or BoxFit.scaleDown
          child: SizedBox(
            width: 1280, // base width of your design
            height: 720, // base height of your design
            child: Center(
              child: Column(
                children: [
                  Text(
                    "10:00",
                    style: TextStyle(
                      fontFamily: "Technology",
                      fontSize: 200,
                      height: 1.0,
                      color: Colors.redAccent,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              Home.toUpperCase(),
                              style: TextStyle(fontSize: 50, height: 1.0),
                            ),
                          ),
                          DigitalText(
                            text: homeScore,
                            fontSize: 250,
                            color: Colors.yellow,
                          ),
                          Row(
                            children: [
                              ScoreButton(
                                label: "+1",
                                onPressed: () => updateScore('home', 1),
                                color: Colors.green,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "-1",
                                onPressed: () => updateScore('home', -1),
                                color: Colors.redAccent,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "+2",
                                onPressed: () => updateScore('home', 2),
                                color: Colors.lightBlue,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "+3",
                                onPressed: () => updateScore('home', 3),
                                color: Colors.orange,
                              ),
                            ],
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            "24",
                            style: TextStyle(
                              fontFamily: "Technology",
                              fontSize: 150,
                              height: 1.0,
                              color: Colors.red,
                            ),
                          ),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                child: const Text("Reset - 14"),
                              ),
                              const SizedBox(width: 20),
                              ElevatedButton(
                                onPressed: () {},
                                child: const Text("Reset"),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              Away.toUpperCase(),
                              style: TextStyle(fontSize: 50, height: 1.0),
                            ),
                          ),

                          DigitalText(
                            text: awayScore,
                            fontSize: 250,
                            color: Colors.yellow,
                          ),
                          Row(
                            children: [
                              ScoreButton(
                                label: "+1",
                                onPressed: () => updateScore('away', 1),
                                color: Colors.green,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "-1",
                                onPressed: () => updateScore('away', -1),
                                color: Colors.redAccent,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "+2",
                                onPressed: () => updateScore('away', 2),
                                color: Colors.lightBlue,
                              ),
                              SizedBox(width: 8),
                              ScoreButton(
                                label: "+3",
                                onPressed: () => updateScore('away', 3),
                                color: Colors.orange,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text("FOULS", style: TextStyle(fontSize: 30)),
                                DigitalText(
                                  text: homeFouls,
                                  fontSize: 100,
                                  color: Colors.green,
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text("TIMEOUT", style: TextStyle(fontSize: 30)),
                                DigitalText(
                                  text: homeTimeouts,
                                  fontSize: 100,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text("TIMEOUT", style: TextStyle(fontSize: 30)),
                                DigitalText(
                                  text: awayTimeouts,
                                  fontSize: 100,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text("FOULS", style: TextStyle(fontSize: 30)),
                                DigitalText(
                                  text: awayFouls,
                                  fontSize: 100,
                                  color: Colors.green,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
