import 'package:flutter/foundation.dart';
import '../../core/utils/platform_info.dart';
import '../../domain/entities/character.dart';
import '../../domain/usecases/get_characters.dart';

class CharacterProvider extends ChangeNotifier {
  final GetCharacters getCharacters;
  
  List<Character> _characters = [];
  bool _isLoading = false;
  String? _error;

  List<Character> get characters => _characters;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get currentPlatform => PlatformInfo.currentPlatform;
  String get platformIcon => PlatformInfo.platformIcon;

  CharacterProvider({required this.getCharacters});

  Future<void> loadCharacters() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getCharacters();
    result.fold(
      (failure) => _error = 'Error loading characters',
      (characters) => _characters = characters,
    );

    _isLoading = false;
    notifyListeners();
  }
}