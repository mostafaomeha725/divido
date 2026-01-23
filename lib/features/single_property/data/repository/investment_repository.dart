import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/single_property/data/models/investment_response.dart';

class InvestmentRepository {
  final NetworkService networkService;

  InvestmentRepository(this.networkService);

  Future<Either<Failure, CalculateReturnsResponse>> calculateReturns({
    required int propertyId,
    required double amount,
  }) async {
    final response = await networkService.postData(
      endPoint: EndPoints.calculateReturns,
      data: {
        'property_id': propertyId,
        'amount': amount,
      },
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final calculateReturnsResponse =
            CalculateReturnsResponse.fromJson(data);
        return Right(calculateReturnsResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, InvestmentWalletResponse>> investWithWallet({
    required int propertyId,
    required double amount,
  }) async {
    final response = await networkService.postData(
      endPoint: EndPoints.investments,
      data: {
        'property_id': propertyId,
        'amount': amount,
        'payment_method': 'wallet',
      },
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final investmentWalletResponse =
            InvestmentWalletResponse.fromJson(data);
        return Right(investmentWalletResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, InvestmentCardResponse>> investWithCard({
    required int propertyId,
    required double amount,
  }) async {
    final response = await networkService.postData(
      endPoint: EndPoints.investments,
      data: {
        'property_id': propertyId,
        'amount': amount,
        'payment_method': 'card',
      },
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final investmentCardResponse = InvestmentCardResponse.fromJson(data);
        return Right(investmentCardResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, InvestmentCalculatorResponse>> calculateInvestment({
    required int propertyId,
    required double amount,
    required int years,
  }) async {
    final response = await networkService.postData(
      endPoint: '${EndPoints.propertyCalculator}/$propertyId/calculator',
      data: {
        'amount': amount,
        'years': years,
      },
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final calculatorResponse =
            InvestmentCalculatorResponse.fromJson(data);
        return Right(calculatorResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }
}

