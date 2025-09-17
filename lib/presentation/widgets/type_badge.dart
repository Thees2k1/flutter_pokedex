//create a stateless widget called TypeBadge take in the tilte and backgroundColor as parameters. return a rounded container with the tilte at center.
import 'package:flutter/material.dart';

class TypeBadge extends StatelessWidget {
  const TypeBadge({super.key, required this.type});

  final PokeType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: type.color,
      ),
      child: Text(
        type.name,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(color: Colors.white),
      ),
    );
  }
}

class PokeType {
  final String name;
  final Color color;
  PokeType({required this.color, required this.name});
}
