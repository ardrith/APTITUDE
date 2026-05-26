import 'dart:convert';

class Student {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String currentQualification;
  final String primaryInterest;
  final DateTime registeredAt;

  // Aptitude assessment scores (0 to 30 points typically)
  Map<String, int> categoryScores;
  bool isAssessmentCompleted;
  String? recommendedTrack;
  String? selectedCourseId;

  // Counseling booking details
  String? bookedTimeSlot;
  DateTime? bookedDate;

  // Feedback details
  double? feedbackRating;
  String? feedbackComments;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.currentQualification,
    required this.primaryInterest,
    required this.registeredAt,
    this.categoryScores = const {},
    this.isAssessmentCompleted = false,
    this.recommendedTrack,
    this.selectedCourseId,
    this.bookedTimeSlot,
    this.bookedDate,
    this.feedbackRating,
    this.feedbackComments,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'currentQualification': currentQualification,
      'primaryInterest': primaryInterest,
      'registeredAt': registeredAt.toIso8601String(),
      'categoryScores': categoryScores,
      'isAssessmentCompleted': isAssessmentCompleted,
      'recommendedTrack': recommendedTrack,
      'selectedCourseId': selectedCourseId,
      'bookedTimeSlot': bookedTimeSlot,
      'bookedDate': bookedDate?.toIso8601String(),
      'feedbackRating': feedbackRating,
      'feedbackComments': feedbackComments,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      currentQualification: map['currentQualification'] ?? '',
      primaryInterest: map['primaryInterest'] ?? '',
      registeredAt: DateTime.parse(map['registeredAt'] ?? DateTime.now().toIso8601String()),
      categoryScores: Map<String, int>.from(map['categoryScores'] ?? {}),
      isAssessmentCompleted: map['isAssessmentCompleted'] ?? false,
      recommendedTrack: map['recommendedTrack'],
      selectedCourseId: map['selectedCourseId'],
      bookedTimeSlot: map['bookedTimeSlot'],
      bookedDate: map['bookedDate'] != null ? DateTime.parse(map['bookedDate']) : null,
      feedbackRating: map['feedbackRating']?.toDouble(),
      feedbackComments: map['feedbackComments'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Student.fromJson(String source) => Student.fromMap(json.decode(source));

  // Compute the total quiz score
  int get totalScore => categoryScores.values.fold(0, (sum, val) => sum + val);

  // Identify the highest scoring category
  String get highestCategory {
    if (categoryScores.isEmpty) return "None";
    String best = categoryScores.keys.first;
    int maxScore = categoryScores[best] ?? 0;
    categoryScores.forEach((key, val) {
      if (val > maxScore) {
        maxScore = val;
        best = key;
      }
    });
    return best;
  }
}
