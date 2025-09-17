import 'package:flutter/material.dart';
import 'package:flutter_pokedex/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox('pokemonBox');
  runApp(ProviderScope(child: PokedexApp()));
}
