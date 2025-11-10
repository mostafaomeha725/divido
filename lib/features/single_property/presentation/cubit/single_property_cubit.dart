import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'single_property_state.dart';

class SinglePropertyCubit extends Cubit<SinglePropertyState> {
  SinglePropertyCubit() : super(SinglePropertyInitial());
}
