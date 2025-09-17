import 'package:hive/hive.dart';
import 'package:flutter_pokedex/data/models/pokemon.dart';

class PokemonCacheDataSource {
  final _box = Hive.box('pokemonBox');

  Future<List<Pokemon>?> getCachedPokemonList() async {
    if (_box.containsKey('pokemonList')) {
      final cachedData = _box.get('pokemonList') as List;
      return cachedData
          .map((e) => Pokemon.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return null;
  }

  Future<void> cachePokemonList(List<Pokemon> pokemonList) async {
    await _box.put('pokemonList', pokemonList.map((e) => e.toJson()).toList());
  }
}
