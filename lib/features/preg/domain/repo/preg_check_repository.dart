import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:preg_check_mod/features/preg/data/models/guidance_data_model.dart';
import 'package:preg_check_mod/features/preg/data/models/preg_log_data_model.dart';


class PregCheckRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseFunctions functions;

  PregCheckRepository({
    required this.firestore,
    required this.auth,
    required this.functions,
  });

  Future<GuidanceDataModel> submitCheckIn(
      PregLogDataModel log,
      ) async {

    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not found');
    }


    await firestore
        .collection('users')
        .doc(user.uid)
        .collection('pregnancyLogs')
        .add({
      'userId': user.uid,
      'pregnancyWeek': log.pregnancyWeek,
      'symptoms': log.symptoms,
      'severity': log.severity,
      'notes': log.notes,
      'createdAt': FieldValue.serverTimestamp(),
    });


    final callable = functions.httpsCallable(
      'generatePregnancyGuidance',
    );

    final result = await callable.call({
      'pregnancyWeek': log.pregnancyWeek,
      'symptoms': log.symptoms,
      'severity': log.severity,
      'notes': log.notes,
    });

    final data =
    Map<String, dynamic>.from(result.data);


    return GuidanceDataModel(
      careLevel: data['careLevel'] ?? '',
      summary: data['summary'] ?? '',
      guidance: data['guidance'] ?? '',
      doctorQuestions:
      List<String>.from(
        data['doctorQuestions'] ?? [],
      ),
      disclaimer:
      data['disclaimer'] ?? '',
    );
  }
}