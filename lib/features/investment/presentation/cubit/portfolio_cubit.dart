import 'package:divido/core/network/endpoints.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/features/investment/data/model/portfolio_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'portfolio_state.dart';

class PortfolioCubit extends Cubit<PortfolioState> {
  PortfolioCubit(this._networkService) : super(PortfolioInitial());

  final NetworkService _networkService;

  Future<void> loadPortfolio({String range = '1M'}) async {
    emit(PortfolioLoading());
    showLoading();

    final response = await _networkService.getData(
      endPoint: EndPoints.portfolio,
      queryParameters: {'range': range},
    );

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
        emit(PortfolioFailure(failure.message));
      },
      (raw) {
        final res = PortfolioResponse.fromJson(
          Map<String, dynamic>.from(raw as Map),
        );
        if (res.success && res.data != null) {
          emit(PortfolioSuccess(res.data!, selectedRange: range));
        } else {
          final msg = res.message.isNotEmpty ? res.message : 'Failed to load portfolio';
          showError(msg);
          emit(PortfolioFailure(msg));
        }
      },
    );
  }
}
