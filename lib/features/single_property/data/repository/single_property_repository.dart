import 'package:dartz/dartz.dart';
import 'package:divido/core/error/failure.dart';
import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/features/single_property/data/models/funding_timeline_response.dart';
import 'package:divido/features/single_property/data/models/similar_properties_response.dart';
import 'package:divido/features/single_property/data/models/single_property_response.dart';

class SinglePropertyRepository {
  final NetworkService networkService;

  SinglePropertyRepository(this.networkService);

  Future<Either<Failure, SinglePropertyResponse>> getSingleProperty(
    String propertyId,
  ) async {
    final response = await networkService.getData(
      endPoint: '${EndPoints.homeProperties}/$propertyId',
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final singlePropertyResponse =
            SinglePropertyResponse.fromJson(data);
        return Right(singlePropertyResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, FundingTimelineResponse>> getFundingTimeline(
    String propertyId,
  ) async {
    final response = await networkService.getData(
      endPoint: '${EndPoints.homeProperties}/$propertyId/funding-timeline',
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final fundingTimelineResponse =
            FundingTimelineResponse.fromJson(data);
        return Right(fundingTimelineResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }

  Future<Either<Failure, SimilarPropertiesResponse>> getSimilarProperties(
    String propertyId, {
    int limit = 5,
  }) async {
    final response = await networkService.getData(
      endPoint: '${EndPoints.homeProperties}/$propertyId/similar',
      queryParameters: {'limit': limit},
    );

    return response.fold((failure) => Left(failure), (data) {
      try {
        final similarPropertiesResponse =
            SimilarPropertiesResponse.fromJson(data);
        return Right(similarPropertiesResponse);
      } catch (e) {
        return Left(Failure(e.toString()));
      }
    });
  }
}
