import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../../core/constants/app_colors.dart';
import '../screens/home/home_screen.dart';
import '../screens/explore/explore_screen.dart';
import '../screens/chat/chat_screen.dart';
import '../screens/trips/trips_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/map/map_screen.dart';
import '../screens/alerts/travel_alerts_screen.dart';

// Placeholder for screens
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ExploreScreen(),
    ChatScreen(),
    TripsScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    AppState.currentTabIndex.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    AppState.currentTabIndex.removeListener(_handleTabChange);
    super.dispose();
  }

  void _handleTabChange() {
    setState(() {
      _currentIndex = AppState.currentTabIndex.value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _currentIndex == 0 ? AppBar(
        title: const Text('AI Travel Partner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => const TravelAlertsScreen()));
            },
          ),
        ],
      ) : null,
      body: _screens[_currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppState.setTabIndex(2); // Jump to chat
        },
        backgroundColor: AppColors.primaryBlue,
        elevation: 4,
        child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: 70, // Increased height to accommodate labels
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              AppState.setTabIndex(index);
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: AppColors.primaryBlue,
            unselectedItemColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            selectedFontSize: 12,
            unselectedFontSize: 12,
            showSelectedLabels: true,
            showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            // Empty item for the FAB notch
            BottomNavigationBarItem(
              icon: SizedBox.shrink(),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              activeIcon: Icon(Icons.map_rounded),
              label: 'Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ), // BottomNavigationBar
      ), // SizedBox
    ), // BottomAppBar
  ); // Scaffold
}
}
