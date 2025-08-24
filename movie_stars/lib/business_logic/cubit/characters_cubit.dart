import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:movie_stars/data/models/Character.dart';
import 'package:movie_stars/data/repositories/character_repository.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  List<Character> characters = [];
  final CharacterRepository characterRepository;
  CharactersCubit(this.characterRepository) : super(CharactersInitial());

  List<Character> getAllCharacters() {
    characterRepository.getAllCharacter().then((characters) {
      emit(CharactersLoadingState(characters));
      this.characters = characters;
    });

    return characters;
  }
}
