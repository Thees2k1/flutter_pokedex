import 'package:flutter/material.dart';
import 'package:flutter_pokedex/data/models/pokemon.dart';
import 'package:flutter_pokedex/presentation/screens/detail_screen.dart';
import 'package:flutter_pokedex/presentation/screens/home_screen.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';
import 'package:go_router/go_router.dart';

class PokedexApp extends StatelessWidget {
  PokedexApp({super.key});

  final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final pokemon = extra["pokemon"] as Pokemon;
          final pokemonList = extra["pokemonList"] as List<Pokemon>;
          return DetailScreen(
            pokemon: pokemon,
            pokemonList: pokemonList,
          );
        },
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light, // Auto switch based on system theme
    );
  }
}
