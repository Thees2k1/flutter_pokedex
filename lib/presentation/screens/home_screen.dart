import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/constants/constants.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';
import 'package:flutter_pokedex/presentation/widgets/poke_card.dart';
import 'package:flutter_pokedex/presentation/widgets/search_bar.dart';
import 'package:flutter_pokedex/presentation/widgets/sort_button.dart';
import 'package:flutter_pokedex/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonService = ref.watch(pokemonServiceProvider);

    return Scaffold(
        backgroundColor: AppColors.primary,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  top: 12, left: 12, right: 12, bottom: 24),
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.pokeball,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        "POKEBALL",
                        style: AppTextStyles.headline.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: RoundedSearchBar()),
                      SizedBox(
                        width: 16,
                      ),
                      SortButton(),
                    ],
                  )
                ],
              ),
            ),
            Expanded(
                child: Container(
              margin: const EdgeInsets.only(left: 4, right: 4, bottom: 4),
              decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [AppShadows.inner]),
              child: FutureBuilder(
                  future: pokemonService.fetchPokemonList(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return const Center(child: Text('Error'));
                    }
                    if (snapshot.hasData) {
                      final pokemonList = snapshot.data!;
                      return Padding(
                        padding:
                            const EdgeInsets.only(left: 12, right: 12, top: 24),
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                          ),
                          itemCount: pokemonList.length,
                          itemBuilder: (BuildContext context, int index) {
                            final pokemon = pokemonList[index];
                            return PokeCard(
                              pokemon: pokemon,
                              onTap: () {
                                context.push('/detail/:${pokemon.number}',
                                    extra: {
                                      'pokemon': pokemon,
                                      'pokemonList': pokemonList
                                    });
                              },
                            );
                          },
                        ),
                      );
                    }
                    return const Center(child: Text('No data'));
                  }),
            )),
          ],
        ));
  }
}
