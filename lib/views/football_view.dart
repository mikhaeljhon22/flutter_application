import 'package:flutter/material.dart';

class FootballView extends StatelessWidget {
  final players = [
    "Lionel Messi",
    "Cristiano Ronaldo",
    "Neymar Jr",
    "Kylian Mbappé",
    "Kevin De Bruyne",
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: players.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.sports_soccer),
          title: Text(players[index]),
        );
      },
    );
  }
}
