import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_pokedex/data/models/pokemon.dart';
import 'package:flutter_pokedex/data/datasources/pokemon_cache_datasource.dart';

class PokemonService {
  final Dio dio;
  final PokemonCacheDataSource cacheDataSource;

  PokemonService({required this.dio, required this.cacheDataSource});

  Future<List<Pokemon>> fetchPokemonList({int limit = 20}) async {
    try {
      List<Pokemon>? cachedPokemonList =
          await cacheDataSource.getCachedPokemonList();
      if (cachedPokemonList != null) {
        print('Using cached data');
        return cachedPokemonList;
      }

      // Use compute to run the fetch task in a separate isolate
      final detailedResults =
          await compute(_fetchPokemonList, {'limit': limit, 'dio': dio});

      // Cache the data
      await cacheDataSource.cachePokemonList(detailedResults);

      return detailedResults;
    } catch (e) {
      throw Exception('Failed to load Pokémon list: $e');
    }
  }

  static Future<List<Pokemon>> _fetchPokemonList(
      Map<String, dynamic> params) async {
    final int limit = params['limit'];
    final Dio dio = params['dio'];

    final response = await dio.get(
      'https://pokeapi.co/api/v2/pokemon',
      queryParameters: {'limit': limit},
    );

    if (response.statusCode == 200) {
      List results = response.data['results'];
      List<Pokemon> detailedResults = [];

      for (var pokemon in results) {
        final detailResponse = await dio.get(pokemon['url']);
        if (detailResponse.statusCode == 200) {
          var pokemonDetail = Pokemon.fromJson(detailResponse.data);

          // Fetch species data for description
          final speciesUrl = detailResponse.data['species']['url'];
          final speciesResponse = await dio.get(speciesUrl);
          if (speciesResponse.statusCode == 200) {
            final description =
                speciesResponse.data['flavor_text_entries'][0]['flavor_text'];
            pokemonDetail = pokemonDetail.copyWith(description: description);
          }

          detailedResults.add(pokemonDetail);
        }
      }

      return detailedResults;
    } else {
      throw Exception('Failed to load Pokémon list');
    }
  }
}
