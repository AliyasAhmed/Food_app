import 'package:flutter/material.dart';

class CatagoryModel {
  String name;
  IconData icon;
  Color boxColor;

  CatagoryModel({
    required this.name,
    required this.icon,
    required this.boxColor,
  });

  static getCatagories() {
    List catagoeies = [];
    catagoeies.add(
      CatagoryModel(
        name: "Salad",
        icon: Icons.local_dining,
        boxColor: Colors.green,
      ),
    );

    catagoeies.add(
      CatagoryModel(
        name: "Cake",
        icon: Icons.local_cafe,
        boxColor: Colors.pink,
      ),
    );

    catagoeies.add(
      CatagoryModel(
        name: "Pie",
        icon: Icons.pie_chart,
        boxColor: Colors.brown,
      ),
    );
    catagoeies.add(
      CatagoryModel(
        name: "Smoothie",
        icon: Icons.local_drink,
        boxColor: Colors.blueGrey,
      ),
    );
    return catagoeies;
  }
}
