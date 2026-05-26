import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';
import '../registration/registration_modal.dart';

class HomeScreen extends StatefulWidget {
  final AppStateNotifier appState;

  const HomeScreen({super.key, required this.appState});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activeFilter = "All Programs";

  final List<String> _filters = [
    "All Programs",
    "Engineering",
    "Finance",
    "Data Science",
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    // Filter courses dynamically based on selection
    final filteredCourses = _activeFilter == "All Programs"
        ? AppConstants.courses
        : AppConstants.courses.where((c) => c['category'] == _activeFilter).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HERO HEADER SECTION
          _buildHeroHeader(context, isMobile),
          const SizedBox(height: 36),

          // 2. INTERACTIVE CATEGORIES FILTER ROW
          _buildFilterRow(context),
          const SizedBox(height: 24),

          // 3. BENTO ACADEMIC PROGRAMS GRID
          _buildAcademicGrid(context, filteredCourses, isMobile),
          const SizedBox(height: 48),

          // 4. TESTIMONIALS & ACCREDITATIONS
          _buildBottomDisclosures(context, isMobile),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildHeroHeader(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Academic Programs",
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: isMobile ? 32 : 48,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            AppConstants.academyTagline,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppConstants.textMuted,
              fontSize: isMobile ? 15 : 18,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterRow(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _filters.map((filter) {
          final isSelected = _activeFilter == filter;
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: ChoiceChip(
              label: Text(
                filter,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppConstants.textMuted,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _activeFilter = filter);
                }
              },
              selectedColor: AppConstants.activeFilterBg,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  color: isSelected ? AppConstants.primaryNavy : AppConstants.borderOutline,
                  width: 1,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAcademicGrid(BuildContext context, List<Map<String, dynamic>> filteredCourses, bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        int crossAxisCount = 3;
        if (screenWidth < 600) {
          crossAxisCount = 1;
        } else if (screenWidth < 950) {
          crossAxisCount = 2;
        }

        final double itemWidth = (screenWidth - (crossAxisCount - 1) * 24) / crossAxisCount;

        return Wrap(
          spacing: 24,
          runSpacing: 24,
          children: [
            // List of Course cards
            ...filteredCourses.map((course) {
              return _buildCourseCard(context, course, itemWidth);
            }),

            // Can't Decide CTA card (Asymmetric bento element)
            _buildCTAAsymmetricCard(context, itemWidth),
          ],
        );
      },
    );
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> course, double width) {
    final student = widget.appState.currentStudent;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.borderOutline, width: 1.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000E27),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Graphic Image Container
          Stack(
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  color: AppConstants.bgSurfaceLow,
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                  child: Image.network(
                    course['imageUrl'] as String,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(course['icon'] as IconData, color: AppConstants.primaryNavy, size: 48),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppConstants.accentYellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    course['category'] as String,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.primaryNavy,
                    ),
                  ),
                ),
              )
            ],
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: AppConstants.primaryNavy,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 64, // Keep descriptions uniform
                  child: Text(
                    course['description'] as String,
                    style: const TextStyle(color: AppConstants.textMuted, fontSize: 13, height: 1.4),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: Colors.black12, height: 1),
                const SizedBox(height: 16),
                
                // Card Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.timer, color: AppConstants.secondaryGold, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          course['duration'] as String,
                          style: const TextStyle(
                            color: AppConstants.textMuted,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (student == null) {
                          showDialog(
                            context: context,
                            builder: (context) => Dialog(
                              backgroundColor: Colors.transparent,
                              insetPadding: const EdgeInsets.all(16),
                              child: RegistrationModal(appState: widget.appState),
                            ),
                          );
                        } else {
                          widget.appState.navigateTo(ActiveScreen.quiz);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryNavy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                      child: const Text("Check My Aptitude", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCTAAsymmetricCard(BuildContext context, double width) {
    return Container(
      width: width,
      height: 380, // Matches standard card heights roughly
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppConstants.primaryNavy,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F000E27),
            blurRadius: 15,
            offset: Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Can't decide on a program?",
            style: TextStyle(
              color: AppConstants.accentYellow,
              fontWeight: FontWeight.bold,
              fontSize: 22,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Take our comprehensive General Aptitude Diagnostic to find the fields where you naturally excel.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              if (widget.appState.currentStudent == null) {
                showDialog(
                  context: context,
                  builder: (context) => Dialog(
                    backgroundColor: Colors.transparent,
                    insetPadding: const EdgeInsets.all(16),
                    child: RegistrationModal(appState: widget.appState),
                  ),
                );
              } else {
                widget.appState.navigateTo(ActiveScreen.quiz);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: AppConstants.accentYellow,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Start General Diagnostic",
                    style: TextStyle(
                      color: AppConstants.primaryNavy,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: AppConstants.primaryNavy, size: 16),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomDisclosures(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 36),
      decoration: BoxDecoration(
        color: AppConstants.bgSurfaceLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.borderOutline),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;
          final cellWidth = isWide ? (constraints.maxWidth - 48) / 3 : constraints.maxWidth;

          final items = [
            _buildDisclosureCell(
              cellWidth,
              "Aptitude Standards",
              "Our assessment methodology is aligned with the International Standards of Psychometric Excellence, ensuring fair and accurate career guidance.",
            ),
            _buildDisclosureCell(
              cellWidth,
              "Accreditation",
              "AptitudeAcademy is recognized by top-tier universities and global corporations as a leading indicator of academic and professional success.",
            ),
            _buildDisclosureCell(
              cellWidth,
              "Privacy & Data",
              "Your results are confidential and protected by 256-bit encryption. We never share student performance data with third parties without explicit consent.",
            ),
          ];

          return isWide 
              ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start, children: items) 
              : Column(children: items);
        },
      ),
    );
  }

  Widget _buildDisclosureCell(double width, String title, String body) {
    return Container(
      width: width,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppConstants.primaryNavy),
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: const TextStyle(color: AppConstants.textMuted, fontSize: 12, height: 1.45),
          )
        ],
      ),
    );
  }
}

extension ColorExtension on Color {
  static const Color whiteEF = Color(0xFFEFEFEF);
}
