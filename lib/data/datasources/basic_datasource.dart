class BasicDataSource {
  List<Map<String, dynamic>> getPokemonList() {
    return List<Map<String, dynamic>>.generate(20, (index) {
      return {
        'name': 'pokemon_$index',
        'url': 'https://pokeapi.co/api/v2/pokemon/$index/'
      };
    });
  }
}
