import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';

class AssessmentScreen extends StatefulWidget {
  final AppStateNotifier appState;

  const AssessmentScreen({super.key, required this.appState});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _HomeScreenState {}

class _AssessmentScreenState extends State<AssessmentScreen> {
  // Timer count matching the 14:48 in the screenshot
  int _secondsRemaining = 14 * 60 + 48;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _timer?.cancel();
      }
    });
  }

  String _getFormattedTime() {
    final m = _secondsRemaining ~/ 60;
    final s = _secondsRemaining % 60;
    return "$m:${s < 10 ? '0' : ''}$s";
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    final questions = AppConstants.quizQuestions;
    final currentIndex = widget.appState.currentQuestionIndex;
    final currentQuestion = questions[currentIndex];
    
    final questionId = currentQuestion['id'] as int;
    final categoryName = currentQuestion['category'] as String;
    final questionText = currentQuestion['question'] as String;
    final options = currentQuestion['options'] as List;

    // Selected option index for this question (nullable)
    final selectedOptionIndex = widget.appState.selectedAnswers[questionId];

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 12 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. SOPHISTICATED PROGRESS HEADER
          _buildProgressHeader(context, categoryName, isMobile),
          const SizedBox(height: 16),
          _buildCategorySegments(context, categoryName),
          const SizedBox(height: 36),

          // 2. QUESTION CARD
          _buildQuestionCard(context, currentIndex, questions.length, questionText, options, selectedOptionIndex, questionId, isMobile),
          const SizedBox(height: 32),

          // 3. BENTO CONTEXTUAL WIDGETS
          _buildBentoWidgets(context, isMobile),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildProgressHeader(BuildContext context, String currentCategory, bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "CURRENT PHASE",
              style: TextStyle(
                color: AppConstants.secondaryGold,
                fontWeight: FontWeight.bold,
                fontSize: 11,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              currentCategory,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: isMobile ? 22 : 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              "Time Remaining",
              style: TextStyle(color: AppConstants.textMuted, fontSize: 11),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.timer, color: AppConstants.primaryNavy, size: 20),
                const SizedBox(width: 6),
                Text(
                  _getFormattedTime(),
                  style: const TextStyle(
                    color: AppConstants.primaryNavy,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            )
          ],
        )
      ],
    );
  }

  Widget _buildCategorySegments(BuildContext context, String activeCategory) {
    // Categories matching AppConstants: Accounts, IT, Management, Marketing
    final cats = [
      AppConstants.catAccounts,
      AppConstants.catIT,
      AppConstants.catManagement,
      AppConstants.catMarketing,
    ];

    final int activeIdx = cats.indexOf(activeCategory);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - 36) / 4;
        
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(cats.length, (index) {
            final cat = cats[index];
            final String shortLabel = cat.split(' ').first;
            
            double progressFactor = 0.0;
            if (index < activeIdx) {
              progressFactor = 1.0; // Completed
            } else if (index == activeIdx) {
              progressFactor = 0.45; // Active (45% matching screenshot)
            } else {
              progressFactor = 0.0; // Unreached
            }

            return Container(
              width: constraints.maxWidth > 600 ? width : (constraints.maxWidth - 12) / 2,
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        shortLabel,
                        style: TextStyle(
                          color: index <= activeIdx ? AppConstants.primaryNavy : AppConstants.textMuted.withOpacity(0.5),
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        "${(progressFactor * 100).toInt()}%",
                        style: TextStyle(
                          color: index <= activeIdx ? AppConstants.primaryNavy : AppConstants.textMuted.withOpacity(0.5),
                          fontSize: 11,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 6),
                  Stack(
                    children: [
                      Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppConstants.bgSurfaceHigh.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: progressFactor,
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: index == activeIdx ? AppConstants.accentYellow : AppConstants.primaryNavy,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildQuestionCard(
    BuildContext context,
    int index,
    int total,
    String text,
    List options,
    int? selectedOptionIndex,
    int questionId,
    bool isMobile,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppConstants.borderOutline, width: 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000E27),
            blurRadius: 15,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Stack(
        children: [
          // Left Blue Accent border
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(width: 4, color: AppConstants.primaryNavy),
          ),

          Padding(
            padding: EdgeInsets.all(isMobile ? 20 : 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Question ${index + 1 < 10 ? '0' : ''}${index + 1} of $total",
                  style: const TextStyle(color: AppConstants.textMuted, fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  text,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: isMobile ? 18 : 24,
                    color: AppConstants.primaryNavy,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 36),

                // Options cards
                Column(
                  children: List.generate(options.length, (idx) {
                    final option = options[idx];
                    final optionText = option['text'] as String;
                    final isSelected = selectedOptionIndex == idx;
                    final String optionLetter = String.fromCharCode(65 + idx); // A, B, C, D

                    return GestureDetector(
                      onTap: () => widget.appState.answerQuestion(questionId, idx),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFFD7E3FF) : Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: isSelected ? AppConstants.primaryNavy : AppConstants.borderOutline,
                            width: isSelected ? 2.0 : 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  // Letter Badge
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppConstants.primaryNavy : Colors.transparent,
                                      border: Border.all(color: isSelected ? AppConstants.primaryNavy : AppConstants.borderOutline),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Center(
                                      child: Text(
                                        optionLetter,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: isSelected ? Colors.white : AppConstants.primaryNavy,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      optionText,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                        color: AppConstants.textOnSurface,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            // Checkmark Icon
                            Icon(
                              Icons.check_circle,
                              color: isSelected ? AppConstants.primaryNavy : Colors.transparent,
                              size: 20,
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                const Divider(color: Colors.black12, height: 1),
                const SizedBox(height: 28),

                // Controls Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flag_outlined, color: AppConstants.textMuted.withOpacity(0.7), size: 18),
                        const SizedBox(width: 6),
                        Text(
                          "Report Issue",
                          style: TextStyle(
                            color: AppConstants.textMuted.withOpacity(0.7),
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () {
                            if (index == total - 1) {
                              widget.appState.completeAssessment();
                            } else {
                              widget.appState.nextQuestion();
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppConstants.primaryNavy),
                            foregroundColor: AppConstants.primaryNavy,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: const Text("Skip", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: selectedOptionIndex == null
                              ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Please select an option to continue.")),
                                  );
                                }
                              : () {
                                  if (index == total - 1) {
                                    widget.appState.completeAssessment();
                                  } else {
                                    widget.appState.nextQuestion();
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.primaryNavy,
                            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                          child: Row(
                            children: [
                              Text(
                                index == total - 1 ? "Save & Finish" : "Save & Next",
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward, size: 16),
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBentoWidgets(BuildContext context, bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;
        final cellWidth = isWide ? (constraints.maxWidth - 24) * 0.65 : constraints.maxWidth;
        final tipWidth = isWide ? (constraints.maxWidth - 24) * 0.33 : constraints.maxWidth;

        final list = [
          // Focus mode card
          Container(
            width: cellWidth,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppConstants.bgSurfaceLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppConstants.borderOutline),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Hand writing grayscale image slot
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuAek90-sBe_xarF1Uiu_89bveSEKLQbkGcvO87v0Yua5DnVurk7RsM4v9HzOd18wGcdHIdq3Q1s9gFi8RU9GU9DaNcVSZX2Q915vT_d77v5rPc6Xlk8PFMERdS_tbgQWgFFqpRODrYv3BM71K2LwurHJ4jW04fd-VhvMdc0-XVbfIAyh4Qe99kC_ISXJuvsclgoAHWPxRfZwK0QGlpNBB3KbIKDMtY1dDqjmy2BDk-QtYTd39GBYKCwDTtV2K6dfAq1yc0LWl1kTZkf",
                      ),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(Colors.grey, BlendMode.saturation),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Focus Mode Active",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppConstants.primaryNavy),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Notifications and external distractions have been muted to ensure your cognitive performance remains optimal during this session.",
                        style: TextStyle(color: AppConstants.textMuted, fontSize: 12, height: 1.4),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),

          if (!isWide) const SizedBox(height: 16),

          // Test Tip Card
          Container(
            width: tipWidth,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppConstants.accentYellow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.tips_and_updates, color: AppConstants.primaryNavy, size: 28),
                SizedBox(height: 8),
                Text(
                  "TEST TIP",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryNavy,
                    letterSpacing: 1.0,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "\"In logic puzzles involving rates, always find the 'total work' units first to calculate changes in workforce.\"",
                  style: TextStyle(
                    color: AppConstants.primaryNavy,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    fontSize: 12,
                    height: 1.35,
                  ),
                )
              ],
            ),
          )
        ];

        return isWide 
            ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: list) 
            : Column(children: list);
      },
    );
  }
}
