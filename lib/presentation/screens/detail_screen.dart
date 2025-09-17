import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/utils/type_colors.dart';
import 'package:flutter_pokedex/data/models/pokemon.dart';
import 'package:flutter_pokedex/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DetailScreen extends ConsumerWidget {
  const DetailScreen(
      {super.key, required this.pokemon, required this.pokemonList});

  final Pokemon pokemon;
  final List<Pokemon> pokemonList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentPokemonIndexProvider);

    return Scaffold(
      body: Stack(
        children: [
          // Background with Pokémon type color
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            color: TypeColors.getColor(pokemon.types[0]),
            child: Column(
              children: [
                // Custom Navbar
                SafeArea(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          pokemon.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Pokémon image at top right
                Expanded(
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Image.network(
                          pokemon.imageUrl,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // White card for Pokémon details
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: MediaQuery.of(context).size.height * 0.6,
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Stats',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text('Height: ${pokemon.height}'),
                              Text('Weight: ${pokemon.weight}'),
                              Text('Types: ${pokemon.types.join(', ')}'),
                              Text(
                                  'Abilities: ${pokemon.abilities.join(', ')}'),
                              const SizedBox(height: 16),
                              Text('Base Stats:'),
                              Text('HP: ${pokemon.baseStats['hp']}'),
                              Text('Attack: ${pokemon.baseStats['attack']}'),
                              Text('Defense: ${pokemon.baseStats['defense']}'),
                              Text(
                                  'Special Attack: ${pokemon.baseStats['special-attack']}'),
                              Text(
                                  'Special Defense: ${pokemon.baseStats['special-defense']}'),
                              Text('Speed: ${pokemon.baseStats['speed']}'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Navigation buttons

          Positioned(
            left: 16,
            top: MediaQuery.of(context).size.height / 2,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: currentIndex > 0
                  ? () {
                      ref.read(currentPokemonIndexProvider.notifier).state--;
                      context.go(
                        '/detail/${pokemonList[currentIndex - 1].number}',
                        extra: {
                          'pokemon': pokemonList[currentIndex - 1],
                          'pokemonList': pokemonList
                        },
                      );
                    }
                  : null,
            ),
          ),
          Positioned(
            right: 16,
            top: MediaQuery.of(context).size.height / 2,
            child: IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.white),
              onPressed: currentIndex < pokemonList.length - 1
                  ? () {
                      ref.read(currentPokemonIndexProvider.notifier).state++;
                      context.go(
                        '/detail/${pokemonList[currentIndex + 1].number}',
                        extra: {
                          'pokemon': pokemonList[currentIndex + 1],
                          'pokemonList': pokemonList
                        },
                      );
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
