import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../../models/student.dart';
import '../../firebase/firebase_mock.dart';
import 'analytics_service.dart';
import 'gemini_service.dart';

enum ActiveScreen {
  home,
  quiz,
  results,
  booking,
  feedback,
}

class AppStateNotifier extends ChangeNotifier {
  // Navigation State
  ActiveScreen _currentScreen = ActiveScreen.home;
  ActiveScreen get currentScreen => _currentScreen;

  // Student State
  Student? _currentStudent;
  Student? get currentStudent => _currentStudent;

  // Aptitude Assessment State
  int _currentQuestionIndex = 0;
  int get currentQuestionIndex => _currentQuestionIndex;

  // Selected Option Index for each question ID (1-indexed matching app_constants)
  final Map<int, int> _selectedAnswers = {};
  Map<int, int> get selectedAnswers => Map.unmodifiable(_selectedAnswers);

  // Gemini Career Guidance AI Report
  String? _geminiReport;
  String? get geminiReport => _geminiReport;
  bool _isGeneratingReport = false;
  bool get isGeneratingReport => _isGeneratingReport;

  // Statistics Dashboard (Simulated real-time)
  int _visitorCount = 542;
  int get visitorCount => _visitorCount;

  // Live support chat history
  final List<Map<String, dynamic>> _chatMessages = [
    {
      "isUser": false,
      "text": "Hello! Welcome to Apex Horizon Academy. How can I help you discover your path today?",
      "timestamp": "Just now"
    }
  ];
  List<Map<String, dynamic>> get chatMessages => _chatMessages;

  // Firebase simulated reference
  final FirebaseMockService _firebase = FirebaseMockService();

  AppStateNotifier() {
    // Increment visitor count slowly to simulate live web traffic
    _simulateTraffic();
  }

  void _simulateTraffic() async {
    while (true) {
      await Future.delayed(const Duration(seconds: 25));
      _visitorCount += (1 + (DateTime.now().second % 3));
      // Triggers rebuild on landing page metrics dynamically
      notifyListeners();
    }
  }

  // Set active page screen
  void navigateTo(ActiveScreen screen) {
    _currentScreen = screen;
    notifyListeners();
    
    // Log screen change event
    AnalyticsService().logEvent("screen_view", {"screen_name": screen.toString().split('.').last});
  }

  // Register New Student Lead
  Future<void> registerStudent(String name, String email, String phone, String qualification, String interest) async {
    final uid = await _firebase.simulatedAuthSignUp(email);
    
    final newStudent = Student(
      id: uid,
      name: name,
      email: email,
      phone: phone,
      currentQualification: qualification,
      primaryInterest: interest,
      registeredAt: DateTime.now(),
    );

    _currentStudent = newStudent;
    await _firebase.saveStudentRegistration(newStudent);
    
    // Auto-advance to quiz
    _currentQuestionIndex = 0;
    _selectedAnswers.clear();
    _geminiReport = null;
    _currentScreen = ActiveScreen.quiz;
    
    notifyListeners();
  }

  // Register Answer to current question
  void answerQuestion(int questionId, int optionIndex) {
    _selectedAnswers[questionId] = optionIndex;
    notifyListeners();
  }

  // Advance to next question
  void nextQuestion() {
    if (_currentQuestionIndex < AppConstants.quizQuestions.length - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  // Regress to previous question
  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }

  // Calculate scores and finalize aptitude test
  Future<void> completeAssessment() async {
    if (_currentStudent == null) return;

    // Reset scores tally
    final Map<String, int> finalScores = {
      AppConstants.catIT: 0,
      AppConstants.catAccounts: 0,
      AppConstants.catManagement: 0,
      AppConstants.catMarketing: 0,
    };

    // Tally answer weights
    _selectedAnswers.forEach((qId, optIdx) {
      final question = AppConstants.quizQuestions.firstWhere((q) => q['id'] == qId);
      final option = (question['options'] as List)[optIdx];
      final weight = option['weight'] as Map<String, int>;

      weight.forEach((category, pts) {
        if (finalScores.containsKey(category)) {
          finalScores[category] = finalScores[category]! + pts;
        }
      });
    });

    _currentStudent!.categoryScores = finalScores;
    _currentStudent!.isAssessmentCompleted = true;
    
    final bestCategory = _currentStudent!.highestCategory;
    _currentStudent!.recommendedTrack = bestCategory;

    // Save scores to virtual Firestore
    await _firebase.updateAptitudeScores(_currentStudent!.id, finalScores, bestCategory);
    
    // Instantly navigate to results loading screen
    _currentScreen = ActiveScreen.results;
    notifyListeners();

    // Trigger AI career counseling compilation
    await generateAICareerReport();
  }

  // Generate Gemini Career Guidance Report
  Future<void> generateAICareerReport() async {
    if (_currentStudent == null) return;
    
    _isGeneratingReport = true;
    _geminiReport = null;
    notifyListeners();

    // Fetch corresponding target course title
    String chosenCourseTitle = "Professional Academy Track";
    final matchingCourse = AppConstants.courses.firstWhere(
      (c) => c['category'] == _currentStudent!.highestCategory,
      orElse: () => AppConstants.courses.first,
    );
    chosenCourseTitle = matchingCourse['title'];

    try {
      final report = await GeminiService().generateCareerReport(_currentStudent!, chosenCourseTitle);
      _geminiReport = report;
    } catch (e) {
      _geminiReport = "Error compiling guidance path: $e";
    } finally {
      _isGeneratingReport = false;
      notifyListeners();
    }
  }

  // Select Academy Course Track
  Future<void> selectAcademyCourse(String courseId) async {
    if (_currentStudent == null) return;
    await _firebase.saveSelectedCourse(_currentStudent!.id, courseId);
    notifyListeners();
  }

  // Book a Counseling appointment with a Mentor
  Future<void> bookCounselingSlot(DateTime date, String timeSlot) async {
    if (_currentStudent == null) return;
    await _firebase.saveCounselingBooking(_currentStudent!.id, date, timeSlot);
    _currentScreen = ActiveScreen.feedback; // Advance to feedback page next
    notifyListeners();
  }

  // Submit academy rating feedback
  Future<void> submitFeedback(double rating, String comments) async {
    if (_currentStudent == null) return;
    await _firebase.saveFeedback(_currentStudent!.id, rating, comments);
    _currentScreen = ActiveScreen.home; // Return to landing page upon completion
    notifyListeners();
  }

  // Send messaging in the support chat overlay
  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    _chatMessages.add({
      "isUser": true,
      "text": text,
      "timestamp": "Just now"
    });
    notifyListeners();

    AnalyticsService().logEvent("support_chat_sent", {"message_length": text.length});

    // Auto-respond simulating active support desk / AI counselor
    Future.delayed(const Duration(milliseconds: 1000), () {
      String response = "Thanks for reaching out! A career advisor from our team has been notified and will contact you directly at ${_currentStudent?.phone ?? 'your registered number'}.";
      
      final normalizedText = text.toLowerCase();
      if (normalizedText.contains("fee") || normalizedText.contains("cost") || normalizedText.contains("price")) {
        response = "Our course fees range from \$1,500 to \$3,200 depending on the specialization duration. We offer monthly installment plans, standard learning scholarships, and 100% placement refund guarantees! Would you like a detailed catalog sent to your email?";
      } else if (normalizedText.contains("duration") || normalizedText.contains("time") || normalizedText.contains("month")) {
        response = "Specializations span from 4 months (Growth Marketing) to 12 months (Full Stack Software Engineering). All classes feature hybrid weekend/evening models tailored perfectly for students and working professionals.";
      } else if (normalizedText.contains("placement") || normalizedText.contains("job") || normalizedText.contains("hired")) {
        response = "We partner with over 180 leading digital design agencies, IT firms, and corporate financial groups. Our graduates obtain dedicated 1-on-1 resume reviews, mock code assessments, and recruitment pipeline fast-tracking.";
      }

      _chatMessages.add({
        "isUser": false,
        "text": response,
        "timestamp": "Just now"
      });
      notifyListeners();
    });
  }

}
