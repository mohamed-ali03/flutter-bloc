import 'package:movie_stars/data/models/Character.dart';
import 'package:movie_stars/data/web_services/characters_web_services.dart';

class CharacterRepository {
  final CharactersWebServices charactersWebServices;

  CharacterRepository(this.charactersWebServices);

  Future<List<Character>> getAllCharacter() async {
    final characters = await charactersWebServices.getAllCharacter();
    return characters
        .map((character) => Character.fromJson(character))
        .toList();
  }
}
