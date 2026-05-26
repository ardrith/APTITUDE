import 'package:flutter/material.dart';

class AnalyticsEvent {
  final DateTime timestamp;
  final String eventName;
  final Map<String, dynamic> parameters;

  AnalyticsEvent({
    required this.eventName,
    required this.parameters,
  }) : timestamp = DateTime.now();
}

class AnalyticsService extends ChangeNotifier {
  // Singleton Pattern
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  final List<AnalyticsEvent> _events = [];

  List<AnalyticsEvent> get events => List.unmodifiable(_events);

  void logEvent(String eventName, Map<String, dynamic> parameters) {
    final event = AnalyticsEvent(eventName: eventName, parameters: parameters);
    _events.insert(0, event); // Newest events first
    
    // Debug print
    debugPrint("📊 [Google Analytics 4] Logged event '$eventName' with params: $parameters");
    
    notifyListeners();
  }

  void clearLogs() {
    _events.clear();
    notifyListeners();
  }
}
