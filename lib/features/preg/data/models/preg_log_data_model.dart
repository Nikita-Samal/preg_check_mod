import 'package:flutter/material.dart';

class PregLogDataModel {
  final int pregnancyWeek;
  final List<String> symptoms;
  final String severity;
  final String notes;

  PregLogDataModel({
    required this.pregnancyWeek,
    required this.symptoms,
    required this.severity,
    required this.notes,
  });
}