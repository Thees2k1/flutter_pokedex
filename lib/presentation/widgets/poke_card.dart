import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';
import 'package:flutter_pokedex/data/models/pokemon.dart';

class PokeCard extends StatelessWidget {
  const PokeCard({super.key, required this.pokemon, this.onTap});
  final Pokemon pokemon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: const [AppShadows.dropShadowSmall],
            borderRadius: BorderRadius.circular(8)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Text('#${pokemon.number}'),
            ),
            CachedNetworkImage(
              imageUrl: pokemon.imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover, // Ensures the image covers the full box
              placeholder: (context, url) => const CircularProgressIndicator(),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.error, size: 48),
            ),
            Text(pokemon.name, style: AppTextStyles.body3)
          ],
        ),
      ),
    );
  }
}
