import 'package:flutter/material.dart';

class AppConstants {
  static const String academyName = "Aptitude";
  static const String academyTagline = "Discover your potential. Select a program to evaluate your natural aptitude and technical readiness.";

  // High-fidelity Light Corporate Theme Palette (matching screenshots)
  static const Color primaryNavy = Color(0xFF000E27);     // Deep midnight navy
  static const Color secondaryGold = Color(0xFF705D00);    // Warm corporate gold
  static const Color accentYellow = Color(0xFFFCD400);     // Bright amber yellow
  static const Color bgWarmLight = Color(0xFFFCF9F8);     // Off-white background
  static const Color bgSurfaceLow = Color(0xFFF6F3F2);    // Low container background
  static const Color bgSurfaceHigh = Color(0xFFEAE7E7);   // High contrast grey
  static const Color textOnSurface = Color(0xFF1C1B1B);   // Near black text
  static const Color textMuted = Color(0xFF44474F);       // Slate grey text
  static const Color borderOutline = Color(0xFFC4C6D0);   // Visual border lines
  static const Color activeFilterBg = Color(0xFF000E27);   // Filter pill background
  
  // Dynamic Categories from Screenshot
  static const String catAccounts = "Accounting & Finance";
  static const String catIT = "IT & Logic";
  static const String catManagement = "Management";
  static const String catMarketing = "Marketing Strategy";

  // Gradient definitions matching clean aesthetics
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryNavy, Color(0xFF0D254C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [accentYellow, Color(0xFFFFE16D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF34D399), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Unified Course Catalog (Academic Programs from Screenshot)
  static final List<Map<String, dynamic>> courses = [
    {
      "id": "chartered_accounting",
      "title": "Chartered Accounting",
      "category": "Finance",
      "aptitudeCategory": catAccounts,
      "duration": "45 Min",
      "description": "Master the complexities of global taxation, auditing, and corporate financial strategy through a rigorous professional pathway.",
      "icon": Icons.account_balance,
      "color": primaryNavy,
      "imageUrl": "https://lh3.googleusercontent.com/aida-public/AB6AXuBKyU60NAaJbQfpd5iTE9gNWkTJCoZw-HbEjk9lZ5ij2rlgg-UURmSFnLf0cxwkmwY5bHpRgly7p5QJkGuuv-2swfCtPVfheFI1oEYqgFCDea6P9Sq8ykNwQvbssfSGKvxXMWigbdGCkQUgNipA445ThnGIFncZKuehQll4acASYxITVQ5Ze__CiKMQigPjTNSJzmuusENb-iJcxJrL0ad61C4t4HE_rBUsUQbZF27npCi_j8Ux3XEqOD1Aloh4PYTGl47ZNJ1QNpWz"
    },
    {
      "id": "software_engineering",
      "title": "Software Engineering",
      "category": "Engineering",
      "aptitudeCategory": catIT,
      "duration": "60 Min",
      "description": "Develop architecturally sound systems and scalable digital solutions using modern paradigms and computational logic.",
      "icon": Icons.terminal,
      "color": primaryNavy,
      "imageUrl": "https://lh3.googleusercontent.com/aida-public/AB6AXuDyGGQpf1tOFf3kLg-lJ9pmvmAKLFKB5Z2aaz4K7gUU_Q2UPDq7dJde6qweAtkYcPeP5UZpRWF9JwnHpb4GcRqhRf2Z_DW4-dpP9TFcDaRcsLigSIlRl6mbM-XFHC6Az-Yu8kMjROro6qQaF8VYtSL5UD5Z1H0G0ezlhCYeOLWGUW4iQXrKvIvi5cRMf3bBAAl6ckU7sHxXjJdOyS9uJQ_XZiYiUiP2mFR3cr0DAkHQ8TU9rp7KvsBVIoi6-qmUEBlgV_fVog4_0LNK"
    },
    {
      "id": "business_analytics",
      "title": "Business Analytics",
      "category": "Data Science",
      "aptitudeCategory": catManagement,
      "duration": "50 Min",
      "description": "Bridge the gap between raw data and strategic decision-making using advanced statistical models and business intelligence.",
      "icon": Icons.analytics,
      "color": primaryNavy,
      "imageUrl": "https://lh3.googleusercontent.com/aida-public/AB6AXuA2_eT1wKqS0RHYyIQf2ldTTXjjTIbLNywUmPr0zJXxkvfcVNCEfWz5qxZ8_9aDR5otFX-ZoN5RYBFZ3FfUPX96z8QpdODgTaDlB_tR4p0p2neo5nTa498SAGEKNnliWKjHxZxU7lF3M1hLBHCsrLF4-XiAIzqMkFUaRfo7s5YUQgciLjHawjrswypLdMX58VgNPXNHnAyBzIZsD3VQ2p0bRSAIBTir1CsifhDqK1jw_aYzdR54uSXw7aYukclybbAzan04Ax8F4q6s"
    },
    {
      "id": "quantitative_economics",
      "title": "Quantitative Economics",
      "category": "Finance",
      "aptitudeCategory": catAccounts,
      "duration": "55 Min",
      "description": "Apply rigorous mathematical methods to economic theory and analyze global market dynamics with precision.",
      "icon": Icons.show_chart,
      "color": primaryNavy,
      "imageUrl": "https://lh3.googleusercontent.com/aida-public/AB6AXuBqpP4DW-1EmK1zyiYp00dBlKPlHWCVWfH3HL0XVaWqsZo2UmxRiYPGwLfcYT-zJgCxH7OvlBqDtC7wSnou1GX5I69jQ3laf64mM_UXqV8YR534to9LrwkCL16Buz7H5w61vUT848vWTyv2UT_JlMQl8NABjJ75hfDDEQ7MJMNUAgd3mUqvI8n0SZDT-lvr_WVdzsil5H0Mw8G2t8E3_-T0J9m0YKq-uqjyuR2VpTcPd_mBwSRWGrlaecOOjsbCcFLXwoSTLL7s9tZ8"
    },
    {
      "id": "mechanical_engineering",
      "title": "Mechanical Engineering",
      "category": "Engineering",
      "aptitudeCategory": catIT,
      "duration": "75 Min",
      "description": "Explore the mechanics of motion and design complex machinery that powers the modern industrial world.",
      "icon": Icons.engineering,
      "color": primaryNavy,
      "imageUrl": "https://lh3.googleusercontent.com/aida-public/AB6AXuAOzRpPWPmZX77vBq4q7w__FX3zYwIwRjqIfeuVngAbdZVNl5Ea21fH1uFWPKcszCpYt0aVLQKjIdbEsHdKPNwITblCNcwzcNrlb0Gw2LVglJeN4NNSrPGsc0NUw0QdlMt-31spY5X_1CKgquFMY8gzKKrET4xY9gX1xXye7Pxp62AKCEs91LBiCwIGZ0kplliom7wmgpQkXBFhgBArvMBrXsubWscp_PJIwR7jpkpLolHBK4p5TngEGmieqUvc8GM0UWHsFhE1Oe1S"
    },
  ];

  // 12 High-fidelity questions: 3 for each of the 4 screenshot categories
  static final List<Map<String, dynamic>> quizQuestions = [
    // ---------------- IT & Logic Category ----------------
    {
      "id": 1,
      "category": catIT,
      "question": "A project requires 5 experts to complete in 12 days. If 2 experts are reassigned elsewhere, how many additional days will the remaining experts need to finish the same project, assuming all work at the same rate?",
      "options": [
        {
          "text": "6 additional days",
          "weight": {catIT: 10, catMarketing: 2, catManagement: 2, catAccounts: 1}
        },
        {
          "text": "8 additional days",
          "weight": {catIT: 10, catMarketing: 1, catManagement: 1, catAccounts: 1} // Correct answer weighted heavily
        },
        {
          "text": "10 additional days",
          "weight": {catIT: 3, catMarketing: 0, catManagement: 1, catAccounts: 0}
        },
        {
          "text": "20 additional days",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 1, catAccounts: 1}
        }
      ]
    },
    {
      "id": 2,
      "category": catIT,
      "question": "If all software developer engines run on electricity, and some engines generate heating anomalies, which of the following logical outcomes is guaranteed?",
      "options": [
        {
          "text": "All heating anomalies are caused by electrical currents.",
          "weight": {catIT: 3, catMarketing: 1, catManagement: 2, catAccounts: 0}
        },
        {
          "text": "Some systems that operate on electricity generate heating anomalies.",
          "weight": {catIT: 10, catMarketing: 2, catManagement: 1, catAccounts: 2}
        },
        {
          "text": "Software developer engines never generate heating anomalies.",
          "weight": {catIT: 0, catMarketing: 0, catManagement: 0, catAccounts: 1}
        },
        {
          "text": "Electricity only powers software developer engines.",
          "weight": {catIT: 1, catMarketing: 1, catManagement: 3, catAccounts: 1}
        }
      ]
    },
    {
      "id": 3,
      "category": catIT,
      "question": "An algorithm processes records in sequences. Each sequence index is double the previous index plus five. If index 1 is 10, what is index 3?",
      "options": [
        {
          "text": "25",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 0, catAccounts: 2}
        },
        {
          "text": "55",
          "weight": {catIT: 10, catMarketing: 1, catManagement: 1, catAccounts: 5}
        },
        {
          "text": "65",
          "weight": {catIT: 2, catMarketing: 0, catManagement: 0, catAccounts: 1}
        },
        {
          "text": "75",
          "weight": {catIT: 1, catMarketing: 1, catManagement: 1, catAccounts: 0}
        }
      ]
    },

    // ---------------- Accounts & Finance Category ----------------
    {
      "id": 4,
      "category": catAccounts,
      "question": "A business registers a net revenue of \$120,000 with a cost of sales at 40% and operational overhead at \$30,000. What is the net profit margin percentage?",
      "options": [
        {
          "text": "35%",
          "weight": {catIT: 1, catMarketing: 2, catManagement: 3, catAccounts: 10}
        },
        {
          "text": "25%",
          "weight": {catIT: 2, catMarketing: 1, catManagement: 2, catAccounts: 5}
        },
        {
          "text": "40%",
          "weight": {catIT: 1, catMarketing: 1, catManagement: 1, catAccounts: 2}
        },
        {
          "text": "15%",
          "weight": {catIT: 0, catMarketing: 0, catManagement: 0, catAccounts: 1}
        }
      ]
    },
    {
      "id": 5,
      "category": catAccounts,
      "question": "Which accounting principle demands that financial transactions must be recorded in the specific period they occur, rather than when the cash is settled?",
      "options": [
        {
          "text": "The Accrual Principle",
          "weight": {catIT: 2, catMarketing: 0, catManagement: 2, catAccounts: 10}
        },
        {
          "text": "The Cash Basis Principle",
          "weight": {catIT: 0, catMarketing: 1, catManagement: 1, catAccounts: 2}
        },
        {
          "text": "The Revenue Realization Principle",
          "weight": {catIT: 1, catMarketing: 1, catManagement: 3, catAccounts: 6}
        },
        {
          "text": "The Matching Principle",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 1, catAccounts: 8}
        }
      ]
    },
    {
      "id": 6,
      "category": catAccounts,
      "question": "If compound annual interest on a \$10,000 bond yields 8% paid semi-annually, what is the interest accrued in the first year?",
      "options": [
        {
          "text": "\$800.00",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 1, catAccounts: 5}
        },
        {
          "text": "\$816.00",
          "weight": {catIT: 3, catMarketing: 1, catManagement: 2, catAccounts: 10}
        },
        {
          "text": "\$400.00",
          "weight": {catIT: 0, catMarketing: 0, catManagement: 0, catAccounts: 1}
        },
        {
          "text": "\$832.00",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 0, catAccounts: 3}
        }
      ]
    },

    // ---------------- Management Category ----------------
    {
      "id": 7,
      "category": catManagement,
      "question": "A team bottleneck is delaying an engineering sprint because the UI design assets are late. As a project lead, what is the best agile response?",
      "options": [
        {
          "text": "Implement temporary placeholder assets, allowing developer progress to continue, and log a blocker retrospective.",
          "weight": {catIT: 4, catMarketing: 2, catManagement: 10, catAccounts: 1}
        },
        {
          "text": "Halt the entire sprint until the designer completes the actual high-fidelity files.",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 1, catAccounts: 2}
        },
        {
          "text": "Demand the developers write design markup without using assets.",
          "weight": {catIT: 3, catMarketing: 1, catManagement: 2, catAccounts: 0}
        },
        {
          "text": "Log an official complaint against the design team department head.",
          "weight": {catIT: 0, catMarketing: 1, catManagement: 0, catAccounts: 4}
        }
      ]
    },
    {
      "id": 8,
      "category": catManagement,
      "question": "When defining Objectives and Key Results (OKRs), which parameter describes the most effective agile objective?",
      "options": [
        {
          "text": "Actionable, qualitative goals that are inspirational and time-bound.",
          "weight": {catIT: 2, catMarketing: 3, catManagement: 10, catAccounts: 2}
        },
        {
          "text": "Strict financial metrics with zero flexibility for team pivots.",
          "weight": {catIT: 1, catMarketing: 1, catManagement: 2, catAccounts: 8}
        },
        {
          "text": "Individual code tasks that trace developer keyboard hours.",
          "weight": {catIT: 6, catMarketing: 0, catManagement: 3, catAccounts: 1}
        },
        {
          "text": "Broad, descriptive statements with no specific timeline boundaries.",
          "weight": {catIT: 1, catMarketing: 2, catManagement: 1, catAccounts: 0}
        }
      ]
    },
    {
      "id": 9,
      "category": catManagement,
      "question": "How should a Scrum Master handle a situation where a developer disagrees with the estimated product backlog story points?",
      "options": [
        {
          "text": "Facilitate a short planning discussion to let both viewpoints explain, then re-vote with estimation cards.",
          "weight": {catIT: 3, catMarketing: 1, catManagement: 10, catAccounts: 1}
        },
        {
          "text": "Override the estimation, imposing the Scrum Master's own personal story point values.",
          "weight": {catIT: 0, catMarketing: 0, catManagement: 0, catAccounts: 2}
        },
        {
          "text": "Always side with the most senior programmer on the team.",
          "weight": {catIT: 2, catMarketing: 1, catManagement: 4, catAccounts: 1}
        },
        {
          "text": "Defer estimation to the final sprint retrospective period.",
          "weight": {catIT: 1, catMarketing: 0, catManagement: 2, catAccounts: 0}
        }
      ]
    },

    // ---------------- Marketing Strategy Category ----------------
    {
      "id": 10,
      "category": catMarketing,
      "question": "If you are launching a SaaS product and want to optimize customer acquisition, which metric should be analyzed first to locate funnel drops?",
      "options": [
        {
          "text": "The Conversion rate at each specific user onboarding transition step.",
          "weight": {catIT: 3, catMarketing: 10, catManagement: 4, catAccounts: 2}
        },
        {
          "text": "The overall organic website visitor count from Google Search SEO.",
          "weight": {catIT: 1, catMarketing: 6, catManagement: 2, catAccounts: 1}
        },
        {
          "text": "The gross monthly financial transactions written to the ledger.",
          "weight": {catIT: 1, catMarketing: 3, catManagement: 1, catAccounts: 8}
        },
        {
          "text": "The code line count of the front-end design repository.",
          "weight": {catIT: 5, catMarketing: 0, catManagement: 0, catAccounts: 0}
        }
      ]
    },
    {
      "id": 11,
      "category": catMarketing,
      "question": "Which advertising campaign model focuses strictly on customer actions like sign-ups, form entries, or purchases?",
      "options": [
        {
          "text": "Cost-Per-Action (CPA) / Performance Marketing",
          "weight": {catIT: 2, catMarketing: 10, catManagement: 3, catAccounts: 4}
        },
        {
          "text": "Cost-Per-Thousand-Impressions (CPM) Brand Awareness",
          "weight": {catIT: 1, catMarketing: 6, catManagement: 2, catAccounts: 2}
        },
        {
          "text": "Search Engine Optimization (SEO) organic catalog indexing",
          "weight": {catIT: 3, catMarketing: 5, catManagement: 1, catAccounts: 1}
        },
        {
          "text": "Referral program email newsletters",
          "weight": {catIT: 1, catMarketing: 4, catManagement: 4, catAccounts: 1}
        }
      ]
    },
    {
      "id": 12,
      "category": catMarketing,
      "question": "A digital design agency notices that a checkout page has a high bounce rate. A quick A/B test is planned. What element is most critical to isolate and test first?",
      "options": [
        {
          "text": "The primary Call-To-Action (CTA) button copy, contrast, and alignment.",
          "weight": {catIT: 2, catMarketing: 10, catManagement: 2, catAccounts: 0}
        },
        {
          "text": "The SQL query execution time in the transaction logs.",
          "weight": {catIT: 8, catMarketing: 1, catManagement: 1, catAccounts: 1}
        },
        {
          "text": "The corporate footer copyright disclaimer text.",
          "weight": {catIT: 0, catMarketing: 1, catManagement: 0, catAccounts: 2}
        },
        {
          "text": "The background image resolution on the desktop header banner.",
          "weight": {catIT: 1, catMarketing: 5, catManagement: 2, catAccounts: 0}
        }
      ]
    }
  ];

  // Backward compatibility color mappings for other modules
  static const Color bgDark = Color(0xFF0D1B2A);       // Deep dark navy
  static const Color bgDarker = Color(0xFF060F1A);     // Darker navy
  static const Color bgCard = Color(0xFF112240);       // Dark card surface
  static const Color textPrimary = Color(0xFFE8EDF5);  // Near white text
  static const Color textSecondary = Color(0xFF8A9BB5); // Muted blue-grey text
  static const Color accentCyan = Color(0xFF38BDF8);   // Bright sky blue
  static const Color accentPurple = Color(0xFFA78BFA); // Soft violet
  static const Color accentEmerald = Color(0xFF34D399); // Bright emerald green
  static const Color accentAmber = Color(0xFFFCD400);  // Yellow accent
}
