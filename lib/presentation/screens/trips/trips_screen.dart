import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Trips'),
          centerTitle: true,
          bottom: TabBar(
            indicatorColor: AppColors.primaryBlue,
            labelColor: AppColors.primaryBlue,
            unselectedLabelColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            tabs: const [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past Trips'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => _showTripDialog(context, 'New Trip'),
            ),
          ],
        ),
        body: const TabBarView(
          children: [
            _UpcomingTripsView(),
            _PastTripsView(),
          ],
        ),
      ),
    );
  }
}

class _UpcomingTripsView extends StatelessWidget {
  const _UpcomingTripsView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      children: [
        _buildTripCard(
          context,
          title: 'Paris Getaway',
          dates: 'Oct 15 - Oct 22',
          imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=400',
          daysLeft: '12 days left',
        ),
        const SizedBox(height: 16),
        _buildTripCard(
          context,
          title: 'Tokyo Adventure',
          dates: 'Dec 05 - Dec 18',
          imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=400',
          daysLeft: '64 days left',
        ),
      ],
    );
  }

  Widget _buildTripCard(BuildContext context, {required String title, required String dates, required String imageUrl, required String daysLeft}) {
    return Container(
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
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConstants.borderRadiusMedium)),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 150,
                color: AppColors.primaryBlue.withOpacity(0.1),
                child: const Center(child: Icon(Icons.image, size: 40, color: AppColors.primaryBlue)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        daysLeft,
                        style: const TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 4),
                    Text(dates, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6))),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _showTripDialog(context, title),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('View Itinerary'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PastTripsView extends StatelessWidget {
  const _PastTripsView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('No past trips yet.'),
    );
  }
}

void _showTripDialog(BuildContext context, String title) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text('Loading itinerary for $title... \n\nConnecting to AI travel agents to sync your latest updates.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Back'),
        ),
      ],
    ),
  );
}
