import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class TravelAlertsScreen extends StatelessWidget {
  const TravelAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Alerts'),
        centerTitle: true,
        actions: [
          IconButton(
             icon: const Icon(Icons.settings_outlined),
             onPressed: () {},
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        children: [
          _buildAlertSectionHeader('CRITICAL ALERTS', Icons.warning_amber_rounded, AppColors.error),
          const SizedBox(height: 8),
          _buildAlertCard(
            context,
            title: 'Flight Delayed',
            description: 'Your flight AF123 to Paris has been delayed by 2 hours due to weather conditions. New departure time: 14:30.',
            time: 'Just now',
            icon: Icons.flight_takeoff,
            color: AppColors.error,
          ),
          
          const SizedBox(height: 24),
          _buildAlertSectionHeader('UPCOMING (NEXT 24H)', Icons.schedule, AppColors.primaryBlue),
           const SizedBox(height: 8),
           _buildAlertCard(
            context,
            title: 'Check-in Reminder',
            description: 'Check-in for your hotel "Le Meurice" opens at 15:00 today. Don\'t forget your passport!',
            time: '2 hours ago',
            icon: Icons.hotel,
            color: AppColors.primaryBlue,
          ),
          
          const SizedBox(height: 24),
          _buildAlertSectionHeader('WEATHER & CROWDS', Icons.cloud_outlined, AppColors.primaryTeal),
          const SizedBox(height: 8),
           _buildAlertCard(
            context,
            title: 'Rain Expected Tomorrow',
            description: '80% chance of rain in Paris tomorrow. We suggest moving your Eiffel Tower visit to today.',
            time: '5 hours ago',
            icon: Icons.water_drop,
            color: AppColors.primaryTeal,
          ),
          _buildAlertCard(
            context,
            title: 'High Crowds at Louvre',
            description: 'Wait times at the Louvre are currently exceeding 2 hours. Consider using your fast-pass.',
            time: 'Yesterday',
            icon: Icons.groups,
            color: AppColors.sunsetOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: color,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildAlertCard(
    BuildContext context, {
    required String title,
    required String description,
    required String time,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      Text(
                        time,
                        style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
