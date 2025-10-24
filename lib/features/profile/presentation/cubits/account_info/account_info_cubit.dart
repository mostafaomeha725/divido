import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'account_info_state.dart';

class AccountInfoCubit extends Cubit<AccountInfoState> {
  AccountInfoCubit() : super(AccountInfoInitial());
}
