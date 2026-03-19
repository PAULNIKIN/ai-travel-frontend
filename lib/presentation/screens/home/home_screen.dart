import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/app_state.dart';
import '../planner/trip_planner_screen.dart';
import '../map/map_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildOfflineIndicator(context),
              const SizedBox(height: AppConstants.paddingMedium),
              _buildSearchBar(context),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildAiSuggestions(context),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildBudgetTracker(context),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildUpcomingTrips(context),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildPopularDestinations(context),
              const SizedBox(height: 100), // Padding for bottom nav + FAB
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, Traveler 👋',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 28,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Where are we going next?',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
              ),
            ],
          ),
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
            child: const Icon(Icons.person, color: AppColors.primaryBlue),
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineIndicator(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primaryTeal.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_done_outlined, size: 16, color: AppColors.primaryTeal),
            SizedBox(width: 8),
            Text(
              'Offline mode active for Paris trip',
              style: TextStyle(fontSize: 12, color: AppColors.primaryTeal, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const MapScreen()));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusCircular),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IgnorePointer(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search destinations, activities...',
                hintStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                ),
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryBlue),
                suffixIcon: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.tune, color: Colors.white, size: 18),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAiSuggestions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.sunsetOrange, size: 20),
              const SizedBox(width: 8),
              Text(
                'AI Suggestions for You',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 140,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMedium),
            scrollDirection: Axis.horizontal,
            children: [
              _buildAiCard(
                context,
                title: 'Plan a Weekend Getaway',
                subtitle: 'Based on your recent search for beaches',
                icon: Icons.beach_access_rounded,
                color: AppColors.primaryTeal,
              ),
              _buildAiCard(
                context,
                title: 'Food Tour in Tokyo',
                subtitle: 'Matching your culinary interests',
                icon: Icons.ramen_dining_rounded,
                color: AppColors.sunsetOrange,
              ),
              _buildAiCard(
                context,
                title: 'Mountain Retreat',
                subtitle: 'Perfect weather expected next week',
                icon: Icons.landscape_rounded,
                color: AppColors.primaryBlue,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetTracker(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
           gradient: const LinearGradient(
              colors: [AppColors.primaryBlue, AppColors.primaryTeal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
           ),
           borderRadius: BorderRadius.circular(20),
           boxShadow: [
              BoxShadow(
                 color: AppColors.primaryBlue.withOpacity(0.3),
                 blurRadius: 15,
                 offset: const Offset(0, 8),
              )
           ]
        ),
        child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
              const Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    Text('Paris Trip Budget', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Icon(Icons.account_balance_wallet_outlined, color: Colors.white70),
                 ],
              ),
              const SizedBox(height: 20),
              const Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    Text('₹1,24,000 spent', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('of ₹2,00,000', style: TextStyle(color: Colors.white70)),
                 ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                 borderRadius: BorderRadius.circular(10),
                 child: LinearProgressIndicator(
                    value: 0.62,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 8,
                 ),
              ),
           ],
        ),
      ),
    );
  }

  Widget _buildAiCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color}) {
    return GestureDetector(
      onTap: () {
        if (title.contains('Plan')) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const TripPlannerScreen()));
        }
      },
      child: Container(
      width: 240,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const Spacer(),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildUpcomingTrips(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Trips',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextButton(
                onPressed: () => AppState.setTabIndex(3), // Jump to Trips
                child: const Text('See All', style: TextStyle(color: AppColors.primaryBlue)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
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
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.flight, color: AppColors.primaryBlue),
              ),
              title: const Text('Paris, France', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 4),
                    Text('Oct 15 - Oct 22', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6))),
                  ],
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'In 12 days',
                  style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularDestinations(BuildContext context) {
     return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular Destinations',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextButton(
                onPressed: () => AppState.setTabIndex(1), // Jump to Explore
                child: const Text('Explore', style: TextStyle(color: AppColors.primaryBlue)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView(
             padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMedium),
            scrollDirection: Axis.horizontal,
            children: [
              _buildDestinationCard(context, 'Bali, Indonesia', '4.9', 'Starting from ₹65,000', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=400'),
              _buildDestinationCard(context, 'Kyoto, Japan', '4.8', 'Starting from ₹98,000', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=400'),
              _buildDestinationCard(context, 'Rome, Italy', '4.7', 'Starting from ₹78,000', 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=400'),
            ],
          ),
        )
      ]
     );
  }

  Widget _buildDestinationCard(BuildContext context, String title, String rating, String price, String imageUrl) {
    return Container(
      width: 160,
      margin: const EdgeInsets.symmetric(horizontal: 8),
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
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConstants.borderRadiusMedium)),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  child: const Center(child: Icon(Icons.image, color: AppColors.primaryBlue)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Text(rating, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6))),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(fontSize: 12, color: AppColors.primaryBlue, fontWeight: FontWeight.w600),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
