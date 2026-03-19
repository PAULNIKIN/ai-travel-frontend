import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms of Service')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Last Updated: March 2026', style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 24),
            _buildSection('1. Acceptance of Terms', 'By using the AI Travel Partner application, you agree to bound by these Terms of Service...'),
            _buildSection('2. Privacy Policy', 'Your privacy is important to us. Please review our Privacy Policy to understand how we collect and use your data...'),
            _buildSection('3. AI Recommendations', 'Our AI-powered recommendations are generated for informational purposes. While we strive for accuracy, actual conditions may vary...'),
            _buildSection('4. User Responsibilities', 'Users are responsible for maintaining the confidentiality of their account information and for all activities that occur under their account...'),
            _buildSection('5. Limitation of Liability', 'AI Travel Partner shall not be liable for any direct, indirect, incidental, or consequential damages resulting from the use of our services...'),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
