import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/character.dart';

interface class CharacterRepository {
  Future<Either<Failure, List<Character>>> getCharacters() {
    throw UnimplementedError();
  }
}