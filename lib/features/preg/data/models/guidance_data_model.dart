class GuidanceDataModel {
  final String careLevel;
  final String summary;
  final String guidance;
  final List<dynamic> doctorQuestions;
  final String disclaimer;

  GuidanceDataModel({
    required this.careLevel,
    required this.summary,
    required this.guidance,
    required this.doctorQuestions,
    required this.disclaimer,
  });
}