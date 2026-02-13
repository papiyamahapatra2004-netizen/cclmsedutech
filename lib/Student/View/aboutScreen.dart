import 'package:edutech/getController/getxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  // --- Theme Colors ---
  static const Color kPrimaryColor = Color(0xFF1565C0); // Corporate Blue
  static const Color kBackgroundColor = Color(0xFFF8F9FA);
  static const Color kCardColor = Colors.white;
  static const Color kTextColor = Color(0xFF37474F);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GetController>();
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "System Overview",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: theme.onTertiary,
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- App Header ---
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.hub_outlined,
                      size: 48,
                      color: kPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "CCLMS EDUTECH",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Text(
                      "V${controller.appVersion.value.toString()}",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // --- Introduction ---
            const Text(
              "System Architecture",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "CCLMS EDUTECH is a comprehensive Enterprise Resource Planning (ERP) ecosystem engineered specifically for Contai College of Learning and Management Science. This platform serves as the digital backbone of the institution, integrating complex academic processes into a unified, user-friendly interface.",
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
              textAlign: TextAlign.justify,
            ),

            const Divider(height: 40),

            // --- Functional Modules (Large Data) ---
            _buildSectionHeader("Core Modules"),

            _buildFeatureBlock(
              "Academic Management",
              "Includes smart attendance tracking with analytics, dynamic class routine management that adjusts for holidays, and digital syllabus distribution.",
              Icons.school_outlined,
              context,
            ),

            _buildFeatureBlock(
              "Examination & Grading",
              "Automated calculation of SGPA/CGPA based on university standards. Provides instant access to digital report cards and examination scheduling dashboards.",
              Icons.assignment_turned_in_outlined,
              context,
            ),

            _buildFeatureBlock(
              "Student Information System (SIS)",
              "Secure centralized storage for student bio-data, academic history (10th/12th scores), and a cloud-based document vault for certificates and IDs.",
              Icons.person_outline,
              context,
            ),

            _buildFeatureBlock(
              "E-Learning Integration",
              "Features a paperless assignment submission portal, a digital library for lecture notes, and a real-time notice board for institutional alerts.",
              Icons.menu_book_outlined,
              context,
            ),

            _buildFeatureBlock(
              "Data Infrastructure",
              "Built on secure cloud architecture ensuring 99.9% uptime. Data is protected with enterprise-grade encryption to maintain strict confidentiality.",
              Icons.security_outlined,
              context,
            ),

            const SizedBox(height: 20),

            // --- Footer ---
            Center(
              child: Text(
                "© 2026 CCLMS Administration\nAll Rights Reserved",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildFeatureBlock(
    String title,
    String description,
    IconData icon,
    context,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: kPrimaryColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
