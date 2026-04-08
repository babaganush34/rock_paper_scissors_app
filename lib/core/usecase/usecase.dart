import 'package:dartz/dartz.dart';
import 'package:rock_scissors_paper_app/core/error/failure.dart';

abstract class Usecase<Type, Params> {
  Future<Either<Failure, Type>> execute(Params params);
}
