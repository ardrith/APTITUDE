import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../../models/student.dart';

class GeminiService {
  static final GeminiService _instance = GeminiService._internal();
  factory GeminiService() => _instance;
  GeminiService._internal();

  String? _apiKey;

  void setApiKey(String? key) {
    _apiKey = key;
    debugPrint("🔑 [Gemini Service] API Key ${key != null && key.isNotEmpty ? 'configured' : 'removed'}");
  }

  bool get hasApiKey => _apiKey != null && _apiKey!.isNotEmpty;

  Future<String> generateCareerReport(Student student, String chosenCourseTitle) async {
    // Artificial slight delay for dramatic AI processing effect
    await Future.delayed(const Duration(milliseconds: 1500));

    if (hasApiKey) {
      try {
        final url = Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey',
        );

        final prompt = _buildPrompt(student, chosenCourseTitle);

        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'contents': [
              {
                'parts': [
                  {'text': prompt}
                ]
              }
            ],
            'generationConfig': {
              'temperature': 0.7,
              'topK': 40,
              'topP': 0.95,
              'maxOutputTokens': 1024,
            }
          }),
        );

        if (response.statusCode == 200) {
          final jsonDecoded = json.decode(response.body);
          final candidates = jsonDecoded['candidates'] as List;
          if (candidates.isNotEmpty) {
            final content = candidates[0]['content'];
            final parts = content['parts'] as List;
            if (parts.isNotEmpty) {
              return parts[0]['text'] as String;
            }
          }
        }
        
        debugPrint("⚠️ [Gemini Service] API Error (Status ${response.statusCode}): ${response.body}");
        // Fallback if API fails
      } catch (e) {
        debugPrint("⚠️ [Gemini Service] Exception encountered: $e");
        // Fallback if exception occurs
      }
    }

    // High fidelity offline fallback generator
    return _generateOfflineReport(student, chosenCourseTitle);
  }

  String _buildPrompt(Student student, String chosenCourseTitle) {
    return """
You are an expert, empathetic Academic Career Counselor at Apex Horizon Academy.
Provide a highly detailed, professional, and personalized Career Guidance Report for a student.

Student Profile:
- Name: ${student.name}
- Primary Interest Field: ${student.primaryInterest}
- Selected Course: $chosenCourseTitle

Aptitude Assessment Results (out of 30 points per category):
- IT & Software Development: ${student.categoryScores[AppConstants.catIT] ?? 0}/30
- Accounts & Finance: ${student.categoryScores[AppConstants.catAccounts] ?? 0}/30
- Management & Business: ${student.categoryScores[AppConstants.catManagement] ?? 0}/30
- Marketing Strategy: ${student.categoryScores[AppConstants.catMarketing] ?? 0}/30

Please compose a premium, structured counseling report. Use clean markdown styling. Format with these headers exactly:

### 1. Executive Suitability Analysis
(Analyze their highest aptitude scores, compare them with their chosen course of '$chosenCourseTitle', and provide an encouraging evaluation of their primary cognitive strengths.)

### 2. Core Strengths & Skill Leverage
(Detail how their performance in their top categories will give them an advantage in the professional landscape.)

### 3. Customized Career Roadmap
(List 3 modern, high-paying career roles suitable for this blended profile, explaining what they do.)

### 4. Apex Horizon Curriculum Strategy
(Outline 3 key phases of study they should focus on in their upcoming course to bridge any gaps and maximize potential.)

### 5. Mentor's Personal Advice
(Give them a final motivational recommendation on developing a growth mindset, networking, and practicing practical application.)
""";
  }

  String _generateOfflineReport(Student student, String chosenCourseTitle) {
    final highestCat = student.highestCategory;
    final itScore = student.categoryScores[AppConstants.catIT] ?? 0;
    final accScore = student.categoryScores[AppConstants.catAccounts] ?? 0;
    final bizScore = student.categoryScores[AppConstants.catManagement] ?? 0;
    final designScore = student.categoryScores[AppConstants.catMarketing] ?? 0;

    String analysisText;
    String strengthsText;
    String careersText;
    String curriculumText;
    String adviceText;

    if (highestCat == AppConstants.catIT) {
      analysisText = """
Hello **${student.name}**, your assessment exhibits a highly pronounced analytical and computational cognitive profile. Your score of **$itScore/30** in IT & Software Development demonstrates a strong natural aptitude for structural logic, algorithmic debugging, and system synthesis. 

Your interest in **$chosenCourseTitle** matches perfectly with this analytical profile. You possess the mental endurance to process hierarchical problems, map variable environments, and design technical frameworks. Your secondary scores indicate that you can blend this technical muscle with supportive business or visual systems to become an invaluable asset.""";

      strengthsText = """
- **Systematic Deconstruction**: The power to break complex runtime crashes or engineering goals into small, isolatable components.
- **Logic & Control Flow**: Exceptional understanding of conditions, data structures, and automation sequences.
- **Supportive Integration**: Combining software development with design patterns ($designScore/30 Design score) to build human-centric products.""";

      careersText = """
1. **Full-Stack Software Architect**: Designing reliable web applications, client-facing interfaces, and cloud database engines.
2. **AI & Machine Learning Engineer**: Deploying custom predictions, clean pipelines, and integrating generative models.
3. **DevOps & Cloud Systems Planner**: Streamlining pipeline automation, scale security controls, and handling hosting environments.""";

      curriculumText = """
- **Phase 1 (Foundations)**: Focus deeply on clean coding practices, data structures, and state management frameworks like Flutter.
- **Phase 2 (Integration)**: Build full-stack architectures connecting modern API interfaces with cloud backend datastores.
- **Phase 3 (Optimization)**: Engage in a live collaborative Capstone project, integrating CI/CD checks and telemetry alerts.""";

      adviceText = "Always remember that software development is less about memorizing code syntax and more about mastering logical problem-solving. Practice building micro-applications daily, participate in developer forums, and never stop debugging with a curious mind.";
    } 
    else if (highestCat == AppConstants.catAccounts) {
      analysisText = """
Hello **${student.name}**, your assessment reveals an immaculate attention to detail and a high affinity for quantitative consistency. Scoring **$accScore/30** in Accounts & Finance demonstrates a natural preference for corporate auditing, numerical systems, compound balances, and resource optimization.

Enrolling in **$chosenCourseTitle** is a highly strategic step. Your profile thrives in structures with strict compliance, mathematical clarity, and performance analysis. Whether managing budgets or analyzing stock sheets, your quantitative precision sets you apart as a critical asset for organizational health.""";

      strengthsText = """
- **Precision Auditing**: A high tolerance for details that catches decimal discrepancies and balancing errors easily.
- **Quantitative Strategy**: The ability to evaluate compound investments, cash flows, and tax margins logically.
- **Structured Compliance**: A disciplined approach to following regulatory legal frameworks and IFRS compliance standards.""";

      careersText = """
1. **Corporate Financial Analyst**: Analyzing company cash positions, building projections, and recommending capital structures.
2. **Tax & Forensic Auditor**: Reviewing accounts transactions to identify tax-saving opportunities or structural leakage.
3. **Portfolio Management Advisor**: Structuring balanced investment funds, evaluating market risks, and optimizing asset allocations.""";

      curriculumText = """
- **Phase 1 (Core Numerics)**: Master professional financial spreadsheets, ledger double-entry systems, and general accounting standards.
- **Phase 2 (Advanced Modeling)**: Learn corporate auditing, international business taxes, and structural accounting scripts.
- **Phase 3 (Strategy)**: Work on a simulated merger valuation project, pitching investment structures to executive mentors.""";

      adviceText = "Financial mastery is the language of business operations. Focus on understanding the story behind the numbers rather than just copying entries. Network with chartered analysts, and build projects tracking corporate valuations.";
    }
    else if (highestCat == AppConstants.catManagement) {
      analysisText = """
Hello **${student.name}**, your assessment highlights a strong profile for leadership, operational alignment, and commercial strategy. Scoring **$bizScore/30** in Management & Business highlights that you are a natural planner, communicator, and team coordinator.

Selecting **$chosenCourseTitle** lines up perfectly with your organizational skills. You have a keen eye for marketing, branding loops, growth bottlenecks, and team alignment. You can synthesize business targets with practical operations to lead products and campaigns successfully.""";

      strengthsText = """
- **Strategic Direction**: Mapping customer acquisition models, competitive analysis, and campaign funnels.
- **Empathetic Operations**: Natural ability to delegate roles, resolve bottleneck friction, and align stakeholders.
- **Commercial Acumen**: Evaluating viral loops, customer conversion metrics, and market-fit parameters.""";

      careersText = """
1. **Agile Product Manager**: Serving as the bridge between software developers, design specialists, and corporate business owners.
2. **Growth Marketing Director**: Coordinating paid and organic campaigns, optimizing funnels, and managing brand positioning.
3. **Management & Strategy Consultant**: Auditing operational pipelines for companies and recommending growth restructures.""";

      curriculumText = """
- **Phase 1 (Business Core)**: Master modern Agile product development, target user research, and strategic roadmapping.
- **Phase 2 (Growth Loops)**: Learn Google Analytics integration, SEO optimization, copy conversion tactics, and paid campaigns.
- **Phase 3 (Leadership)**: Deliver a fully fleshed-out venture launch proposal, pitching operational scale plans to mentors.""";

      adviceText = "Great business leaders do not just manage tasks; they inspire teams and clear road blocks. Develop active listening skills, read deeply about product development, and always keep your users' problems at the center of your decisions.";
    }
    else {
      // Creative Arts & Design fallback
      analysisText = """
Hello **${student.name}**, your assessment showcases a highly imaginative, visual, and empathetic aesthetic profile. Your score of **$designScore/30** in Creative Arts & Design highlights a deep natural talent for user experience layouts, visual styling, color relationships, and product interfaces.

Your chosen course of **$chosenCourseTitle** is an excellent canvas for this visual intelligence. You are naturally motivated to build products that are not just highly functional, but deeply satisfying to interact with. Your appreciation for spacing, layout systems, and user feelings makes you a vital asset in any product team.""";

      strengthsText = """
- **Aesthetic Synthesis**: Curating color palettes, layout typography, and glassmorphic designs seamlessly.
- **Visual Empathy**: Intuitively understanding how users navigate a screen and where they experience friction.
- **Imaginative Innovation**: Developing original concepts, motion graphics, and unique brand representations.""";

      careersText = """
1. **Lead UI/UX Product Designer**: Creating high-fidelity prototypes, wireframes, and design systems for web/mobile apps in Figma.
2. **Creative Brand Director**: Shaping corporate visual guidelines, logos, marketing assets, and product packaging styles.
3. **3D Environment & Motion Designer**: Modeling assets, visual animation clips, and gaming interface elements.""";

      curriculumText = """
- **Phase 1 (Visual Assets)**: Deeply study typography, layout grids, visual hierarchy, and master vector prototyping tools.
- **Phase 2 (UX Research)**: Practice interactive user testing, wireframing journeys, and building responsive design components.
- **Phase 3 (Capstone Project)**: Design an entire cross-platform app prototype, producing a complete responsive design system.""";

      adviceText = "Design is not just what it looks like; it is how it works. Always back up your creative visual layouts with user research and usability data. Keep a running portfolio of designs, and pay close attention to micro-animations in products you love.";
    }

    return """
# Academic Aptitude & AI Guidance Report
*Prepared for **${student.name}** | Target Track: **$chosenCourseTitle***

---

### 1. Executive Suitability Analysis
$analysisText

---

### 2. Core Strengths & Skill Leverage
$strengthsText

---

### 3. Customized Career Roadmap
$careersText

---

### 4. Apex Horizon Curriculum Strategy
$curriculumText

---

### 5. Mentor's Personal Advice
$adviceText
""";
  }
}
