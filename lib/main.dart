import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/services/app_state.dart';
import 'modules/home/home_screen.dart';
import 'modules/assessment/assessment_screen.dart';
import 'modules/recommendation/recommendation_screen.dart';
import 'modules/counseling/booking_widget.dart';
import 'modules/feedback/feedback_widget.dart';
import 'modules/chat/chat_overlay.dart';
import 'modules/registration/registration_modal.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const AcademyApp());
}

class AcademyApp extends StatelessWidget {
  const AcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.academyName,
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final AppStateNotifier _appState = AppStateNotifier();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 960;

    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        final screen = _appState.currentScreen;
        final student = _appState.currentStudent;

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppConstants.bgWarmLight,
          
          // Mobile Side-Drawer Menu
          drawer: isMobile ? _buildMobileDrawer(context, screen, student) : null,

          body: Stack(
            children: [
              // Shell Layout
              Column(
                children: [
                  // 1. Sticky Top Navigation Bar
                  _buildTopNavBar(context, isMobile, screen, student),
                  
                  // 2. Main Page Layout (Sidebar + Canvas Content)
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Sidebar Navigation (Desktop only)
                        if (!isMobile)
                          _buildLeftSidebar(context, screen, student),

                        // Scrollable Main Canvas Swapper
                        Expanded(
                          child: SelectionArea(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              transitionBuilder: (child, animation) {
                                return FadeTransition(opacity: animation, child: child);
                              },
                              child: _getActiveScreenWidget(screen),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3. Simple Footer Bar
                  _buildMiniFooter(context),
                ],
              ),

              // 4. Support Chat sticky overlay layer
              ChatOverlay(appState: _appState),
            ],
          ),
        );
      },
    );
  }

  Widget _getActiveScreenWidget(ActiveScreen screen) {
    switch (screen) {
      case ActiveScreen.home:
        return HomeScreen(appState: _appState, key: const ValueKey('home'));
      case ActiveScreen.quiz:
        return AssessmentScreen(appState: _appState, key: const ValueKey('quiz'));
      case ActiveScreen.results:
        return RecommendationScreen(appState: _appState, key: const ValueKey('results'));
      case ActiveScreen.booking:
        return BookingWidget(appState: _appState, key: const ValueKey('booking'));
      case ActiveScreen.feedback:
        return FeedbackWidget(appState: _appState, key: const ValueKey('feedback'));
    }
  }

  Widget _buildTopNavBar(BuildContext context, bool isMobile, ActiveScreen currentScreen, var student) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppConstants.primaryNavy,
            width: 2.0, // Thick dark top boundary
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo & Burger
          Row(
            children: [
              if (isMobile)
                IconButton(
                  icon: const Icon(Icons.menu, color: AppConstants.primaryNavy),
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                ),
              const SizedBox(width: 8),
              const Text(
                AppConstants.academyName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  letterSpacing: -1.0,
                  color: AppConstants.primaryNavy,
                ),
              ),
            ],
          ),

          // Central Links (Dashboard, Courses, Assessments, History)
          if (!isMobile)
            Row(
              children: [
                _buildTopLink("Courses", ActiveScreen.home, currentScreen),
                _buildTopLink("Assessments", ActiveScreen.quiz, currentScreen, enabled: student != null),
                _buildTopLink("History", ActiveScreen.results, currentScreen, enabled: student != null && student.isAssessmentCompleted),
              ],
            ),

          // Profile Actions
          Row(
            children: [
              const Icon(Icons.notifications_none, color: AppConstants.textMuted, size: 22),
              const SizedBox(width: 16),
              const Icon(Icons.help_outline, color: AppConstants.textMuted, size: 22),
              const SizedBox(width: 16),
              
              // Profile Badge
              Container(
                height: 40,
                padding: const EdgeInsets.only(left: 12),
                decoration: const BoxDecoration(
                  border: Border(left: BorderSide(color: AppConstants.borderOutline)),
                ),
                child: Row(
                  children: [
                    Text(
                      student != null ? student.name.split(' ').first : "Guest",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppConstants.primaryNavy),
                    ),
                    const SizedBox(width: 10),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: const Color(0xFFD7E3FF),
                      foregroundColor: AppConstants.primaryNavy,
                      child: Text(
                        student != null ? student.name.substring(0, 2).toUpperCase() : "JD",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                      ),
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTopLink(String label, ActiveScreen screen, ActiveScreen currentScreen, {bool enabled = true}) {
    final isSelected = currentScreen == screen;
    
    return Container(
      margin: const EdgeInsets.only(left: 28),
      height: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: isSelected
            ? const Border(bottom: BorderSide(color: AppConstants.primaryNavy, width: 2.0))
            : null,
      ),
      child: TextButton(
        onPressed: enabled ? () => _appState.navigateTo(screen) : null,
        style: TextButton.styleFrom(
          foregroundColor: isSelected 
              ? AppConstants.primaryNavy 
              : enabled 
                  ? AppConstants.textMuted 
                  : AppConstants.textMuted.withOpacity(0.3),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildLeftSidebar(BuildContext context, ActiveScreen currentScreen, var student) {
    return Container(
      width: 240,
      decoration: const BoxDecoration(
        color: AppConstants.bgSurfaceLow,
        border: Border(
          right: BorderSide(color: AppConstants.borderOutline, width: 1.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar header
          const Padding(
            padding: EdgeInsets.only(left: 24, top: 32, right: 24, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Student Portal",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: AppConstants.primaryNavy,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Aptitude Tracking",
                  style: TextStyle(color: AppConstants.textMuted, fontSize: 11, fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),

          // Menu Tabs
          _buildSidebarTile("Overview", Icons.dashboard, ActiveScreen.home, currentScreen),
          _buildSidebarTile("Registration", Icons.how_to_reg, ActiveScreen.home, currentScreen, triggerRegister: student == null),
          _buildSidebarTile("Course Selection", Icons.library_books, ActiveScreen.home, currentScreen),
          _buildSidebarTile("Assessment", Icons.quiz, ActiveScreen.quiz, currentScreen, enabled: student != null),
          _buildSidebarTile("Results", Icons.analytics, ActiveScreen.results, currentScreen, enabled: student != null && student.isAssessmentCompleted),
          
          const Spacer(),

          // Bottom support controls
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _appState.sendMessage("Hi! I need support choosing a course."),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryNavy,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline, color: Colors.white, size: 14),
                        SizedBox(width: 8),
                        Text(
                          "Support Chat",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildSidebarActionBtn(Icons.settings, "Settings"),
                const SizedBox(height: 8),
                _buildSidebarActionBtn(Icons.logout, "Logout"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSidebarTile(String label, IconData icon, ActiveScreen screen, ActiveScreen currentScreen, {bool enabled = true, bool triggerRegister = false}) {
    // Determine active highlight: Course Selection highlights if screen == home
    final bool isHighlighted = (label == "Course Selection" && currentScreen == ActiveScreen.home) || 
                                (label == "Overview" && currentScreen == ActiveScreen.home) ||
                                (label == "Registration" && currentScreen == ActiveScreen.home && triggerRegister) ||
                                (label == "Assessment" && currentScreen == ActiveScreen.quiz) ||
                                (label == "Results" && currentScreen == ActiveScreen.results);

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: isHighlighted ? Colors.white : Colors.transparent,
        border: isHighlighted
            ? const Border(left: BorderSide(color: AppConstants.primaryNavy, width: 4.0))
            : null,
      ),
      child: ListTile(
        horizontalTitleGap: 12,
        leading: Icon(
          icon,
          color: isHighlighted 
              ? AppConstants.primaryNavy 
              : enabled 
                  ? AppConstants.textMuted 
                  : AppConstants.textMuted.withOpacity(0.3),
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isHighlighted 
                ? AppConstants.primaryNavy 
                : enabled 
                    ? AppConstants.textOnSurface 
                    : AppConstants.textOnSurface.withOpacity(0.3),
            fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
        onTap: enabled
            ? () {
                if (triggerRegister) {
                  showDialog(
                    context: context,
                    builder: (context) => Dialog(
                      backgroundColor: Colors.transparent,
                      insetPadding: const EdgeInsets.all(16),
                      child: RegistrationModal(appState: _appState),
                    ),
                  );
                } else {
                  _appState.navigateTo(screen);
                }
              }
            : null,
      ),
    );
  }

  Widget _buildSidebarActionBtn(IconData icon, String label) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$label action clicked.")));
      },
      child: Row(
        children: [
          const SizedBox(width: 8),
          Icon(icon, color: AppConstants.textMuted, size: 16),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(color: AppConstants.textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context, ActiveScreen currentScreen, var student) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppConstants.primaryNavy,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.school, color: AppConstants.accentYellow, size: 36),
                  const SizedBox(height: 12),
                  const Text(
                    AppConstants.academyName,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    student != null ? "Active Student: ${student.name}" : "Aptitude Tracking",
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  )
                ],
              ),
            ),
          ),
          _buildDrawerTile("Overview", Icons.dashboard, ActiveScreen.home, currentScreen),
          _buildDrawerTile("Registration", Icons.how_to_reg, ActiveScreen.home, currentScreen, triggerRegister: student == null),
          _buildDrawerTile("Course Selection", Icons.library_books, ActiveScreen.home, currentScreen),
          _buildDrawerTile("Assessment", Icons.quiz, ActiveScreen.quiz, currentScreen, enabled: student != null),
          _buildDrawerTile("Results", Icons.analytics, ActiveScreen.results, currentScreen, enabled: student != null && student.isAssessmentCompleted),
        ],
      ),
    );
  }

  Widget _buildDrawerTile(String label, IconData icon, ActiveScreen screen, ActiveScreen currentScreen, {bool enabled = true, bool triggerRegister = false}) {
    final isSelected = currentScreen == screen;
    
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected 
            ? AppConstants.primaryNavy 
            : enabled 
                ? AppConstants.textMuted 
                : AppConstants.textMuted.withOpacity(0.3),
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected 
              ? AppConstants.primaryNavy 
              : enabled 
                  ? AppConstants.textOnSurface 
                  : AppConstants.textOnSurface.withOpacity(0.3),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 14,
        ),
      ),
      selected: isSelected,
      onTap: enabled
          ? () {
              Navigator.pop(context);
              if (triggerRegister) {
                showDialog(
                  context: context,
                  builder: (context) => Dialog(
                    backgroundColor: Colors.transparent,
                    insetPadding: const EdgeInsets.all(16),
                    child: RegistrationModal(appState: _appState),
                  ),
                );
              } else {
                _appState.navigateTo(screen);
              }
            }
          : null,
    );
  }

  Widget _buildMiniFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppConstants.primaryNavy,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: const Text(
        "© 2026 AptitudeAcademy. All rights reserved. Precision Education Systems.",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white38,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}
