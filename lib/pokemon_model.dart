import 'dart:ui';

import 'package:pokedex/base_stats.dart';

class PokemonModel {
  final String name;
  final int number;
  final String url;
  final Color color;

  final List<String> types;
  final BaseStats baseStats;
  final String description;
  final double height;
  final double weight;
  final String move;

  PokemonModel({
    required this.name,
    required this.number,
    required this.url,
    required this.color,
    required this.types,
    required this.baseStats,
    required this.description,
    required this.height,
    required this.weight,
    required this.move,});
}