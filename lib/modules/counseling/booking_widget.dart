import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';

class BookingWidget extends StatefulWidget {
  final AppStateNotifier appState;

  const BookingWidget({super.key, required this.appState});

  @override
  State<BookingWidget> createState() => _BookingWidgetState();
}

class _BookingWidgetState extends State<BookingWidget> {
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  bool _isBooking = false;

  final List<String> _timeSlots = [
    "09:30 AM - 10:00 AM",
    "10:30 AM - 11:00 AM",
    "11:30 AM - 12:00 PM",
    "02:00 PM - 02:30 PM",
    "03:00 PM - 03:30 PM",
    "04:30 PM - 05:00 PM",
  ];

  // Helper to generate next 5 business days
  List<DateTime> _getAvailableDates() {
    final List<DateTime> dates = [];
    DateTime current = DateTime.now();
    
    // If today is late, start from tomorrow
    if (current.hour >= 17) {
      current = current.add(const Duration(days: 1));
    }

    while (dates.length < 5) {
      if (current.weekday != DateTime.saturday && current.weekday != DateTime.sunday) {
        dates.add(current);
      }
      current = current.add(const Duration(days: 1));
    }
    return dates;
  }

  Future<void> _confirmBooking() async {
    if (_selectedDate == null || _selectedTimeSlot == null) return;

    setState(() => _isBooking = true);

    try {
      await widget.appState.bookCounselingSlot(_selectedDate!, _selectedTimeSlot!);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Counseling session booked successfully! Thank you."),
          backgroundColor: AppConstants.accentEmerald,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Booking error: $e")),
      );
    } finally {
      if (mounted) {
        setState(() => _isBooking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    final dates = _getAvailableDates();
    final student = widget.appState.currentStudent;

    if (student == null) {
      return const Center(child: Text("Registration details missing."));
    }

    return Center(
      child: Container(
        width: isMobile ? size.width - 24 : 640,
        margin: const EdgeInsets.symmetric(vertical: 32),
        padding:  EdgeInsets.all(isMobile ? 20 : 36),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppConstants.accentEmerald.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.perm_phone_msg, color: AppConstants.accentEmerald, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Schedule Your Mentor Session",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        "Lock in a 1-on-1 career briefing with an expert counselor.",
                        style: TextStyle(color: AppConstants.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white12, height: 1),
            const SizedBox(height: 24),

            // Date selector rolling row
            Text(
              "Select a Date",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppConstants.textPrimary),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 72,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  final date = dates[index];
                  final isSelected = _selectedDate != null &&
                      _selectedDate!.year == date.year &&
                      _selectedDate!.month == date.month &&
                      _selectedDate!.day == date.day;

                  final weekday = _getWeekdayString(date.weekday);
                  final day = date.day.toString();
                  final month = _getMonthString(date.month);

                  return GestureDetector(
                    onTap: () => setState(() => _selectedDate = date),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 80,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppConstants.accentEmerald.withOpacity(0.12)
                            : AppConstants.bgDarker.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppConstants.accentEmerald : Colors.white.withOpacity(0.06),
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            weekday,
                            style: TextStyle(
                              color: isSelected ? AppConstants.accentEmerald : AppConstants.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            day,
                            style: TextStyle(
                              color: isSelected ? AppConstants.accentEmerald : AppConstants.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            month,
                            style: TextStyle(
                              color: AppConstants.textSecondary.withOpacity(0.6),
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 28),

            // Time Slots Grid
            Text(
              "Available Time Slots (Your Local Time)",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppConstants.textPrimary),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 480;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _timeSlots.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 2 : 1,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: isWide ? 3.4 : 5.0,
                  ),
                  itemBuilder: (context, index) {
                    final slot = _timeSlots[index];
                    final isSelected = _selectedTimeSlot == slot;

                    return GestureDetector(
                      onTap: () => setState(() => _selectedTimeSlot = slot),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppConstants.accentEmerald.withOpacity(0.12)
                              : AppConstants.bgDarker.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? AppConstants.accentEmerald : Colors.white.withOpacity(0.06),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.access_time,
                              color: isSelected ? AppConstants.accentEmerald : AppConstants.textSecondary,
                              size: 16,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                slot,
                                style: TextStyle(
                                  color: isSelected ? AppConstants.accentEmerald : AppConstants.textPrimary,
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 32),
            const Divider(color: Colors.white12, height: 1),
            const SizedBox(height: 24),

            // Confirm Booking Action
            GestureDetector(
              onTap: (_selectedDate == null || _selectedTimeSlot == null || _isBooking)
                  ? null
                  : _confirmBooking,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: (_selectedDate != null && _selectedTimeSlot != null)
                      ? AppConstants.successGradient
                      : null,
                  color: (_selectedDate == null || _selectedTimeSlot == null)
                      ? Colors.white12
                      : null,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: (_selectedDate != null && _selectedTimeSlot != null)
                      ? [
                          BoxShadow(
                            color: AppConstants.accentEmerald.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ]
                      : null,
                ),
                child: Center(
                  child: _isBooking
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: AppConstants.bgDarker, strokeWidth: 2),
                        )
                      : Text(
                          "Confirm Counseling Session",
                          style: TextStyle(
                            color: (_selectedDate == null || _selectedTimeSlot == null)
                                ? AppConstants.textSecondary.withOpacity(0.5)
                                : AppConstants.bgDarker,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            letterSpacing: 0.5,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getWeekdayString(int day) {
    switch (day) {
      case 1: return "MON";
      case 2: return "TUE";
      case 3: return "WED";
      case 4: return "THU";
      case 5: return "FRI";
      case 6: return "SAT";
      case 7: return "SUN";
      default: return "";
    }
  }

  String _getMonthString(int month) {
    switch (month) {
      case 1: return "JAN";
      case 2: return "FEB";
      case 3: return "MAR";
      case 4: return "APR";
      case 5: return "MAY";
      case 6: return "JUN";
      case 7: return "JUL";
      case 8: return "AUG";
      case 9: return "SEP";
      case 10: return "OCT";
      case 11: return "NOV";
      case 12: return "DEC";
      default: return "";
    }
  }
}
