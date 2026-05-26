import 'package:flutter/material.dart';
import '../models/student.dart';
import '../core/services/analytics_service.dart';

class FirebaseTransactionLog {
  final DateTime timestamp;
  final String action;
  final String path;
  final String details;

  FirebaseTransactionLog({
    required this.action,
    required this.path,
    required this.details,
  }) : timestamp = DateTime.now();
}

class FirebaseMockService extends ChangeNotifier {
  // Singleton Pattern
  static final FirebaseMockService _instance = FirebaseMockService._internal();
  factory FirebaseMockService() => _instance;
  FirebaseMockService._internal();

  final Map<String, Student> _firestoreDb = {};
  final List<FirebaseTransactionLog> _logs = [];

  List<FirebaseTransactionLog> get logs => List.unmodifiable(_logs);
  List<Student> get registeredStudents => _firestoreDb.values.toList();

  void _addLog(String action, String path, String details) {
    final log = FirebaseTransactionLog(action: action, path: path, details: details);
    _logs.insert(0, log);
    debugPrint("🔥 [Firebase simulated] $action -> $path | $details");
    notifyListeners();
  }

  // Simulated Firebase Authentication Sign-Up
  Future<String> simulatedAuthSignUp(String email) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final uid = "usr_${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
    _addLog("FirebaseAuth.createUserWithEmailAndPassword", "/auth/users/$uid", "Successfully created authentication node for email: $email");
    return uid;
  }

  // Simulated Firestore Save Student Registration Record
  Future<void> saveStudentRegistration(Student student) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _firestoreDb[student.id] = student;
    _addLog(
      "Firestore.collection('students').doc('${student.id}').set()", 
      "/students/${student.id}", 
      "Created lead record. Name: ${student.name}, Interest: ${student.primaryInterest}"
    );
    
    // Log Google Analytics event
    AnalyticsService().logEvent("user_registered", {
      "student_id": student.id,
      "qualification": student.currentQualification,
      "primary_interest": student.primaryInterest,
    });
  }

  // Simulated Firestore Update Aptitude Scores
  Future<void> updateAptitudeScores(String studentId, Map<String, int> scores, String bestCategory) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final student = _firestoreDb[studentId];
    if (student != null) {
      student.categoryScores = scores;
      student.isAssessmentCompleted = true;
      student.recommendedTrack = bestCategory;
      _firestoreDb[studentId] = student;

      _addLog(
        "Firestore.collection('students').doc('$studentId').update()", 
        "/students/$studentId", 
        "Updated assessment scores. Top Track: $bestCategory. Total Score: ${student.totalScore}"
      );

      // Log Google Analytics Event
      AnalyticsService().logEvent("assessment_completed", {
        "student_id": studentId,
        "best_category": bestCategory,
        "total_score": student.totalScore,
      });

      notifyListeners();
    }
  }

  // Simulated Firestore Save Counseling Slot Booking
  Future<void> saveCounselingBooking(String studentId, DateTime date, String slot) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final student = _firestoreDb[studentId];
    if (student != null) {
      student.bookedDate = date;
      student.bookedTimeSlot = slot;
      _firestoreDb[studentId] = student;

      _addLog(
        "Firestore.collection('students').doc('$studentId').update()", 
        "/students/$studentId", 
        "Booked mentoring session. Date: ${date.toLocal().toString().split(' ')[0]} at $slot"
      );

      // Log Google Analytics Event
      AnalyticsService().logEvent("counseling_booked", {
        "student_id": studentId,
        "session_date": date.toIso8601String(),
        "time_slot": slot,
      });

      notifyListeners();
    }
  }

  // Simulated Firestore Save Student Course Selection
  Future<void> saveSelectedCourse(String studentId, String courseId) async {
    final student = _firestoreDb[studentId];
    if (student != null) {
      student.selectedCourseId = courseId;
      _firestoreDb[studentId] = student;

      _addLog(
        "Firestore.collection('students').doc('$studentId').update()", 
        "/students/$studentId", 
        "Selected course enrollment: $courseId"
      );

      AnalyticsService().logEvent("course_selected", {
        "student_id": studentId,
        "course_id": courseId,
      });

      notifyListeners();
    }
  }

  // Simulated Firestore Save Feedback
  Future<void> saveFeedback(String studentId, double rating, String comments) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final student = _firestoreDb[studentId];
    if (student != null) {
      student.feedbackRating = rating;
      student.feedbackComments = comments;
      _firestoreDb[studentId] = student;

      _addLog(
        "Firestore.collection('students').doc('$studentId').update()", 
        "/students/$studentId", 
        "Saved feedback rating: ${rating}★. Comments length: ${comments.length} characters"
      );

      AnalyticsService().logEvent("feedback_submitted", {
        "student_id": studentId,
        "rating": rating,
      });

      notifyListeners();
    }
  }

  void clearLogs() {
    _logs.clear();
    notifyListeners();
  }
}
