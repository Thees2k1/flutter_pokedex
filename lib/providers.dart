import 'package:flutter_pokedex/data/repositories/pokemon_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_pokedex/data/datasources/pokemon_cache_datasource.dart';
import 'package:dio/dio.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final pokemonCacheDataSourceProvider = Provider<PokemonCacheDataSource>((ref) {
  return PokemonCacheDataSource();
});

final pokemonServiceProvider = Provider<PokemonService>((ref) {
  final dio = ref.watch(dioProvider);
  final cacheDataSource = ref.watch(pokemonCacheDataSourceProvider);
  return PokemonService(dio: dio, cacheDataSource: cacheDataSource);
});

final currentPokemonIndexProvider = StateProvider<int>((ref) => 0);
