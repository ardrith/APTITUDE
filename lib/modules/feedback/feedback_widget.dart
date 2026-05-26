import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';

class FeedbackWidget extends StatefulWidget {
  final AppStateNotifier appState;

  const FeedbackWidget({super.key, required this.appState});

  @override
  State<FeedbackWidget> createState() => _FeedbackWidgetState();
}

class _FeedbackWidgetState extends State<FeedbackWidget> {
  double _rating = 5.0;
  final TextEditingController _commentController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    setState(() => _isSubmitting = true);

    try {
      await widget.appState.submitFeedback(_rating, _commentController.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Feedback submitted successfully! Redirecting to homepage."),
          backgroundColor: AppConstants.accentCyan,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error submitting feedback: $e")),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Center(
      child: Container(
        width: isMobile ? size.width - 24 : 540,
        margin: const EdgeInsets.symmetric(vertical: 32),
        padding:  EdgeInsets.all(isMobile ? 20 : 32),
        decoration: BoxDecoration(
          color: AppConstants.bgCard,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
          boxShadow: [
            BoxShadow(
              color: AppConstants.bgDarker.withOpacity(0.4),
              blurRadius: 25,
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon header
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConstants.accentPurple.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.rate_review, color: AppConstants.accentPurple, size: 28),
            ),
            const SizedBox(height: 16),

            // Titles
            Text(
              "How was your Experience?",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "We would love to hear your thoughts on our aptitude advisor and selection system.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppConstants.textSecondary, fontSize: 13, height: 1.3),
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white12, height: 1),
            const SizedBox(height: 24),

            // Star Rating Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starValue = index + 1.0;
                final isSelected = starValue <= _rating;
                
                return IconButton(
                  iconSize: 42,
                  icon: Icon(
                    isSelected ? Icons.star : Icons.star_border,
                    color: isSelected ? AppConstants.accentPurple : AppConstants.textSecondary.withOpacity(0.4),
                  ),
                  onPressed: () => setState(() => _rating = starValue),
                );
              }),
            ),
            const SizedBox(height: 8),
            Text(
              _getRatingDescription(_rating),
              style: const TextStyle(
                color: AppConstants.accentPurple,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 28),

            // Comments Box
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Write a comment (Optional)",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentController,
              maxLines: 4,
              maxLength: 250,
              style: const TextStyle(fontSize: 14, color: AppConstants.textPrimary),
              decoration: InputDecoration(
                hintText: "What could we improve? Tell us about your journey...",
                filled: true,
                fillColor: AppConstants.bgDarker.withOpacity(0.3),
              ),
            ),
            const SizedBox(height: 24),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => widget.appState.navigateTo(ActiveScreen.home),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppConstants.textPrimary,
                      side: BorderSide(color: Colors.white.withOpacity(0.12)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Skip", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: _isSubmitting ? null : _submitFeedback,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: AppConstants.primaryGradient,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppConstants.accentCyan.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Center(
                        child: _isSubmitting
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : const Text(
                                "Submit Feedback",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  String _getRatingDescription(double rating) {
    if (rating >= 5.0) return "Excellent! Loved the AI Guidance";
    if (rating >= 4.0) return "Great portal, very informative";
    if (rating >= 3.0) return "Good, met my expectations";
    if (rating >= 2.0) return "Average, could use some tweaks";
    return "Poor, needs improvements";
  }
}
