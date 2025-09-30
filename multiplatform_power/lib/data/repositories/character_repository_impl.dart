import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/character_remote_datasource.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;

  CharacterRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Character>>> getCharacters() async {
    try {
      final result = await remoteDataSource.getCharacters();
      return Right(result);
    } on Exception catch (e) {
      print('Repository error: $e');
      return Left(ServerFailure());
    } catch (e) {
      print('Unknown error: $e');
      return Left(NetworkFailure());
    }
  }
}