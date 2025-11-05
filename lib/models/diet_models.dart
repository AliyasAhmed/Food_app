import 'package:flutter/material.dart';

class DietModel {
  String name;
  IconData icon;
  String level;
  String duration;
  String calories;
  Color boxColor;
  bool viewSelected;

  DietModel({
    required this.name,
    required this.icon,
    required this.level,
    required this.duration,
    required this.calories,
    required this.viewSelected,
    required this.boxColor,
  });

  static getDiests() {
    List diets = [];
    diets.add(
      DietModel(
        name: "Honey Pancake",
        icon: Icons.cake,
        level: "Easy",
        duration: "38min",
        calories: "188cal",
        viewSelected: true,
        boxColor: Colors.green
      ),
    );
    diets.add(
      DietModel(
        name: "Canai Bread",
        icon: Icons.egg,
        level: "Easy",
        duration: "38min",
        calories: "188cal",
        viewSelected: false,
        boxColor: Colors.pink
      ),
    );
    diets.add(
      DietModel(
        name: "Eggs Baked",
        icon: Icons.sanitizer,
        level: "Easy",
        duration: "58min",
        calories: "128cal",
        viewSelected: true,
        boxColor: Colors.amber
      ),
    );
    return diets;
  }
}
