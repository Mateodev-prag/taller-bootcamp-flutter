import 'package:http/http.dart' as http;
import '../../data/datasources/character_remote_datasource.dart';
import '../../data/repositories/character_repository_impl.dart';
import '../../domain/repositories/character_repository.dart';
import '../../domain/usecases/get_characters.dart';
import '../../presentation/providers/character_provider.dart';

class InjectionContainer {
  static CharacterProvider getCharacterProvider() {
    final client = http.Client();
    final remoteDataSource = CharacterRemoteDataSourceImpl(client: client);
    final repository = CharacterRepositoryImpl(remoteDataSource: remoteDataSource);
    final useCase = GetCharacters(repository);
    return CharacterProvider(getCharacters: useCase);
  }
}