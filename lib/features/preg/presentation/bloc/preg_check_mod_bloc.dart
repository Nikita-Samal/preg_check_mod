import 'package:bloc/bloc.dart';
import 'package:preg_check_mod/features/preg/presentation/bloc/preg_check_mod_event.dart';
import 'package:preg_check_mod/features/preg/presentation/bloc/preg_check_mod_state.dart';

import '../../domain/repo/preg_check_repository.dart';


class PregCheckModBloc
    extends Bloc<PregCheckModEvent, PregCheckModState> {

  final PregCheckRepository repository;

  PregCheckModBloc({
    required this.repository,
  }) : super(PregnancyInitial()) {

    on<SubmitPregnancyCheckIn>(_submit);
  }

  Future<void> _submit(
      SubmitPregnancyCheckIn event,
      Emitter<PregCheckModState> emit,
      ) async {

    emit(PregnancyLoading());

    try {

      final result =
      await repository.submitCheckIn(
        event.log,
      );

      emit(
        PregnancySuccess(result),
      );

    } catch (e) {

      emit(
        PregnancyError(
          'We could not complete your check-in. Please try again.',
        ),
      );
    }
  }
}