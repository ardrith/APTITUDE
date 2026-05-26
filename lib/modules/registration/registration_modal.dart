import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';

class RegistrationModal extends StatefulWidget {
  final AppStateNotifier appState;

  const RegistrationModal({super.key, required this.appState});

  @override
  State<RegistrationModal> createState() => _RegistrationModalState();
}

class _RegistrationModalState extends State<RegistrationModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  
  String _qualification = "Undergraduate Student";
  bool _termsChecked = true;
  bool _isLoading = false;

  final List<String> _qualifications = [
    "Secondary Education",
    "Undergraduate Student",
    "Graduate / Professional",
    "Post-Graduate Researcher",
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submitRegistration() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_termsChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to the Terms of Service and Privacy Policy.")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await widget.appState.registerStudent(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _phoneController.text.trim(),
        _qualification,
        AppConstants.catIT, // Default starting category
      );
      
      if (mounted) {
        Navigator.pop(context); // Close the dialog upon successful register
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration failed: $e")),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return Center(
      child: SingleChildScrollView(
        child: Container(
          width: isMobile ? size.width - 24 : 880,
          margin: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: AppConstants.bgWarmLight,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppConstants.borderOutline, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1F000E27),
                blurRadius: 20,
              )
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: The Form itself
              Expanded(
                flex: 5,
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 20 : 36),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          "Join the Academy",
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Start your journey toward academic excellence. Please provide your details below to begin your personalized aptitude track.",
                          style: TextStyle(color: AppConstants.textMuted, fontSize: 13, height: 1.45),
                        ),
                        const SizedBox(height: 28),

                        // Form fields
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Full Name", style: _labelStyle()),
                                  const SizedBox(height: 4),
                                  TextFormField(
                                    controller: _nameController,
                                    keyboardType: TextInputType.name,
                                    decoration: const InputDecoration(
                                      hintText: "e.g. Eleanor Vance",
                                    ),
                                    validator: (val) => val == null || val.trim().isEmpty ? "Name is required" : null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Email Address", style: _labelStyle()),
                                  const SizedBox(height: 4),
                                  TextFormField(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                      hintText: "eleanor@example.edu",
                                    ),
                                    validator: (val) {
                                      if (val == null || val.trim().isEmpty) return "Email is required";
                                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val.trim())) return "Invalid email";
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Phone Number", style: _labelStyle()),
                                  const SizedBox(height: 4),
                                  TextFormField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    decoration: const InputDecoration(
                                      hintText: "+1 (555) 000-0000",
                                    ),
                                    validator: (val) => val == null || val.trim().isEmpty ? "Phone is required" : null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Educational background dropdown
                        Text("Educational Background", style: _labelStyle()),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<String>(
                          value: _qualification,
                          dropdownColor: Colors.white,
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.zero,
                          ),
                          items: _qualifications.map((q) {
                            return DropdownMenuItem<String>(
                              value: q,
                              child: Text(q, style: const TextStyle(fontSize: 14, color: AppConstants.textOnSurface)),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _qualification = val);
                          },
                        ),
                        const SizedBox(height: 24),

                        // Terms and Conditions checkbox
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: _termsChecked,
                              activeColor: AppConstants.primaryNavy,
                              onChanged: (val) {
                                if (val != null) setState(() => _termsChecked = val);
                              },
                            ),
                            const Expanded(
                              child: Text(
                                "I agree to the Terms of Service and Privacy Policy. I understand that my data will be used to personalize my learning experience.",
                                style: TextStyle(color: AppConstants.textMuted, fontSize: 11, height: 1.35),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),

                        // CTA Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _submitRegistration,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppConstants.primaryNavy,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                ),
                                child: _isLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                      )
                                    : const Text(
                                        "Create Account",
                                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                      ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Center(
                          child: Text.rich(
                            TextSpan(
                              text: "Already have an account? ",
                              style: TextStyle(color: AppConstants.textMuted, fontSize: 13),
                              children: [
                                TextSpan(
                                  text: "Sign In",
                                  style: TextStyle(color: AppConstants.primaryNavy, fontWeight: FontWeight.bold),
                                )
                              ]
                            )
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),

              // Right Column: Why Join Us (Visible on desktop only)
              if (!isMobile)
                Expanded(
                  flex: 4,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppConstants.bgSurfaceLow,
                      borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
                      border: Border(left: BorderSide(color: AppConstants.borderOutline, width: 1.0)),
                    ),
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Why Join Us?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: AppConstants.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Benefit 1
                        _buildBenefitRow(
                          context,
                          Icons.psychology,
                          AppConstants.secondaryGold,
                          "Expert Guidance",
                          "Access a network of world-class educators and industry specialists dedicated to your success.",
                        ),
                        const SizedBox(height: 20),

                        // Benefit 2
                        _buildBenefitRow(
                          context,
                          Icons.analytics,
                          AppConstants.primaryNavy,
                          "Data-Driven Insights",
                          "Visualize your progress with precision analytics that pinpoint your strengths and growth areas.",
                        ),
                        const SizedBox(height: 20),

                        // Benefit 3
                        _buildBenefitRow(
                          context,
                          Icons.verified,
                          AppConstants.textMuted,
                          "Global Standards",
                          "Our curricula are mapped to international academic benchmarks for maximum professional impact.",
                        ),
                        const SizedBox(height: 32),

                        // Graphic Image / Card
                        Container(
                          height: 160,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: NetworkImage(
                                "https://lh3.googleusercontent.com/aida-public/AB6AXuBufMXMW_A-Xlfr_HZAykWMXwhoLXxtNSk25kakLJk9iRwEpM-RGiR8DLF9-Z0AiP1-NlI11NttqPyljID_bj4lm8ypTbO-q3JNxnhkrAc2GaRBW4YIDcx3vBBJgysWWSC6xMCgUVhsbtlind-dyW0b5b2vKWijopHzuUT1Btg5R3UN95X0jWkcK3_P2gxdfBOcb9NHgUHeHPKgEQuMbzx1niniZbuvDKk3gG--CdDX_wRtiuaJe956tDD8Xs-HtehZvTcdlg2DJWMg",
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            alignment: Alignment.bottomCenter,
                            color: Colors.black26,
                            padding: const EdgeInsets.all(8),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "Join 15,000+ Students Today",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitRow(BuildContext context, IconData icon, Color iconColor, String title, String body) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppConstants.primaryNavy),
              ),
              const SizedBox(height: 2),
              Text(
                body,
                style: const TextStyle(color: AppConstants.textMuted, fontSize: 12, height: 1.35),
              ),
            ],
          ),
        )
      ],
    );
  }

  TextStyle _labelStyle() {
    return const TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.bold,
      color: AppConstants.primaryNavy,
      letterSpacing: 0.5,
    );
  }
}
