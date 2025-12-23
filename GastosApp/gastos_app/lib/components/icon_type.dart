import 'package:flutter/material.dart';

class IconType extends StatelessWidget {
  final int idCategory;
  const IconType({required this.idCategory, super.key});

  Icon getIconById() => switch (idCategory) {
    1 => Icon(Icons.shop, color: Colors.white),
    2 => Icon(Icons.home, color: Colors.white),
    3 => Icon(Icons.sports_esports, color: Colors.white),
    4 => Icon(Icons.fitness_center, color: Colors.white),
    5 => Icon(Icons.health_and_safety, color: Colors.white),
    6 => Icon(Icons.school, color: Colors.white),
    7 => Icon(Icons.money_off, color: Colors.white),
    _ => Icon(Icons.money_off, color: Colors.white),
  };

  Color getColorById()=> switch(idCategory){
    1 => Colors.green,
    2 => Colors.blue,
    3 => Colors.indigoAccent,
    4 => Colors.amber,
    5 => Colors.redAccent,
    6 => Colors.deepOrange,
    7 => Colors.brown,
    _ => Colors.brown
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: getColorById(),
        borderRadius: BorderRadius.circular(8.0)
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: getIconById(),
      ));
  }
}
