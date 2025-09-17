import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';

class TypeColors {
  static const Map<String, Color> typeColorMap = {
    'normal': AppColors.normal,
    'fire': AppColors.fire,
    'water': AppColors.water,
    'electric': AppColors.electric,
    'grass': AppColors.grass,
    'ice': AppColors.ice,
    'fighting': AppColors.fighting,
    'poison': AppColors.poison,
    'ground': AppColors.ground,
    'flying': AppColors.flying,
    'psychic': AppColors.psychic,
    'bug': AppColors.bug,
    'rock': AppColors.rock,
    'ghost': Colors.deepPurple,
    'dragon': Colors.indigoAccent,
    'dark': Colors.black,
    'steel': Colors.blueGrey,
    'fairy': Colors.pinkAccent,
  };

  static Color getColor(String type) {
    return typeColorMap[type] ?? Colors.grey;
  }
}
