import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class GetCharacters {
  final CharacterRepository repository;

  GetCharacters(this.repository);

  Future<Either<Failure, List<Character>>> call() async {
    return await repository.getCharacters();
  }
}