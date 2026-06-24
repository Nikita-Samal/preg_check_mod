import 'package:preg_check_mod/features/preg/data/models/preg_log_data_model.dart';

abstract class PregCheckModEvent {}

class SubmitPregnancyCheckIn extends PregCheckModEvent {
  final PregLogDataModel log;

  SubmitPregnancyCheckIn(this.log);
}