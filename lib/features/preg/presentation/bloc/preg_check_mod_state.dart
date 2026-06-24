import 'package:preg_check_mod/features/preg/data/models/guidance_data_model.dart';

abstract class PregCheckModState {}

class PregnancyInitial extends PregCheckModState {}

class PregnancyLoading extends PregCheckModState {}

class PregnancySuccess extends PregCheckModState {
  final GuidanceDataModel guidance;

  PregnancySuccess(this.guidance);
}

class PregnancyError extends PregCheckModState {
  final String message;

  PregnancyError(this.message);
}