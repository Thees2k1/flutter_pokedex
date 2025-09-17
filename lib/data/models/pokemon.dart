class Pokemon {
  final String name;
  final int number;
  final String imageUrl;
  final int height;
  final int weight;
  final List<String> types;
  final List<String> abilities;
  final String description;
  final Map<String, int> baseStats;

  Pokemon({
    required this.name,
    required this.number,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.types,
    required this.abilities,
    required this.description,
    required this.baseStats,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      number: json['id'],
      imageUrl: json['sprites']['front_default'],
      height: json['height'],
      weight: json['weight'],
      types: (json['types'] as List)
          .map((typeInfo) => typeInfo['type']['name'] as String)
          .toList(),
      abilities: (json['abilities'] as List)
          .map((abilityInfo) => abilityInfo['ability']['name'] as String)
          .toList(),
      description: ((json['flavor_text_entries']) == null ||
              json['flavor_text_entries'].isEmpty)
          ? ''
          : json['flavor_text_entries'][0]['flavor_text'],
      baseStats: {
        'hp': json['stats'][0]['base_stat'],
        'attack': json['stats'][1]['base_stat'],
        'defense': json['stats'][2]['base_stat'],
        'special-attack': json['stats'][3]['base_stat'],
        'special-defense': json['stats'][4]['base_stat'],
        'speed': json['stats'][5]['base_stat'],
      },
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'id': number,
      'sprites': {'front_default': imageUrl},
      'height': height,
      'weight': weight,
      'types': types
          .map((type) => {
                'type': {'name': type}
              })
          .toList(),
      'abilities': abilities
          .map((ability) => {
                'ability': {'name': ability}
              })
          .toList(),
      'flavor_text_entries': [
        {'flavor_text': description}
      ],
      'stats': [
        {'base_stat': baseStats['hp']},
        {'base_stat': baseStats['attack']},
        {'base_stat': baseStats['defense']},
        {'base_stat': baseStats['special-attack']},
        {'base_stat': baseStats['special-defense']},
        {'base_stat': baseStats['speed']},
      ],
    };
  }

  Pokemon copyWith({
    String? name,
    int? number,
    String? imageUrl,
    int? height,
    int? weight,
    List<String>? types,
    List<String>? abilities,
    String? description,
    Map<String, int>? baseStats,
  }) {
    return Pokemon(
      name: name ?? this.name,
      number: number ?? this.number,
      imageUrl: imageUrl ?? this.imageUrl,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      types: types ?? this.types,
      abilities: abilities ?? this.abilities,
      description: description ?? this.description,
      baseStats: baseStats ?? this.baseStats,
    );
  }
}
