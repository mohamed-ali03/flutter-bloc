// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/src/bloc_provider.dart';
import 'package:movie_stars/business_logic/cubit/characters_cubit.dart';
import 'package:movie_stars/constants/strings.dart';
import 'package:movie_stars/data/repositories/character_repository.dart';
import 'package:movie_stars/data/web_services/characters_web_services.dart';
import 'package:movie_stars/presentation/screens/character_details.dart';
import 'package:movie_stars/presentation/screens/characters_screen.dart';

class AppRouter {
  late CharacterRepository characterRepository;
  late CharactersCubit charactersCubit;
  AppRouter() {
    characterRepository = CharacterRepository(CharactersWebServices());
    charactersCubit = CharactersCubit(characterRepository);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case charactersScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create:
                    (BuildContext context) =>
                        CharactersCubit(characterRepository),
                child: CharactersScreen(),
              ),
        );
      case characterDetails:
        return MaterialPageRoute(builder: (_) => CharacterDetails());
    }
    return null;
  }
}
