import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/profile/data/model/currencies_response.dart';

class CurrenciesRepository {
  final NetworkService networkService;

  CurrenciesRepository(this.networkService);

  Future<Either<Failure, CurrenciesResponse>> getCurrencies() async {
    final response = await networkService.getData(
      endPoint: EndPoints.currencies,
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final currenciesResponse = CurrenciesResponse.fromJson(data);
        return Right(currenciesResponse);
      } catch (e) {
        return Left(Failure('Failed to parse currencies response'));
      }
    });
  }
}
