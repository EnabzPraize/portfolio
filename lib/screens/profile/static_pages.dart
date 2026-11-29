import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../widgets/common/custom_app_bar.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Help & Support'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.support_agent_rounded, size: 48, color: AppColors.secondary),
                    const SizedBox(height: 12),
                    Text(
                      'We are here to assist you 24/7',
                      style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Have an issue with your trip, payment, or tickets? Contact our dedicated travel support team.',
                      style: AppTextStyles.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ListTile(
                      leading: const Icon(Icons.email_outlined, color: AppColors.primary),
                      title: const Text('Email Support'),
                      subtitle: const Text('support@transitease.ng'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                      onTap: () {},
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone_outlined, color: AppColors.primary),
                      title: const Text('Phone Helpline'),
                      subtitle: const Text('+234 (0) 700 872 6748'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                      onTap: () {},
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.secondary),
                      title: const Text('Live WhatsApp Chat'),
                      subtitle: const Text('+234 812 000 9988'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Frequently Asked Questions', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _buildFaqItem(
                'How do I present my ticket during boarding?',
                'You can present the digital QR code boarding pass located under "My Bookings" or in your email directly to the driver/station conductor.',
              ),
              _buildFaqItem(
                'Can I cancel and refund my booking?',
                'Yes, trips can be cancelled up to 2 hours before scheduled departure. Approved refunds will be returned to your payment method automatically.',
              ),
              _buildFaqItem(
                'What is the luggage policy?',
                'Most standard bus and train operators permit one main luggage item (up to 20kg) and one small personal handbag or laptop bag free of charge.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: ExpansionTile(
        title: Text(question, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w600)),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.4)),
          ),
        ],
      ),
    );
  }
}

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Terms & Conditions'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Container(
            padding: AppDimensions.cardPaddingLarge,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppDimensions.cardBorderRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '1. Acceptance of Terms\nBy accessing and using TransitEase, you accept and agree to be bound by the terms and provisions of this agreement.\n\n'
              '2. Booking and Reservations\nAll tickets booked on TransitEase are subject to seat availability and validation by the transport operators (buses and railways). Users must provide accurate passenger information matching valid identification.\n\n'
              '3. Payments & Fees\nAll payments are processed securely via Flutterwave. Service and booking convenience charges are clearly presented before final checkout.\n\n'
              '4. Cancellation and Refunds\nCancellations must be initiated through the application. Refunds are subject to the operator\'s cancellation policy.\n\n'
              '5. Boarding Policies\nPassengers must arrive at the departure terminal at least 30 minutes before the scheduled departure time with their digital QR boarding pass.',
              style: AppTextStyles.bodyMedium.copyWith(height: 1.6, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Privacy Policy'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Container(
            padding: AppDimensions.cardPaddingLarge,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppDimensions.cardBorderRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              'Privacy Policy\n\n'
              'We respect your privacy and are committed to protecting your personal data.\n\n'
              '1. Information We Collect\nWe collect personal details such as your name, email address, phone number, and booking history to facilitate transportation ticketing and notification services.\n\n'
              '2. Payment Security\nPayment card details and banking information are handled directly by PCI-DSS certified payment processors (Flutterwave) and are never stored on our application servers.\n\n'
              '3. How We Use Your Data\nYour data is used solely to generate travel itineraries, confirm reservations, provide QR tickets, and deliver critical journey alerts.',
              style: AppTextStyles.bodyMedium.copyWith(height: 1.6, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
