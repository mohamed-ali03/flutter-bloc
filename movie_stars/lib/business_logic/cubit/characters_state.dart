part of 'characters_cubit.dart';

@immutable
sealed class CharactersState {}

final class CharactersInitial extends CharactersState {}

class CharactersLoadingState extends CharactersState {
  final List<Character> characters;

  CharactersLoadingState(this.characters);
}
