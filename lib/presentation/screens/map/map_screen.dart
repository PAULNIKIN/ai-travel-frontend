import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Static placeholder data for pins
  final List<Map<String, dynamic>> _places = [
    {'name': 'Golden Gate Bridge', 'type': 'Attraction', 'rating': '4.9', 'distance': '2.4 km'},
    {'name': 'Fisherman\'s Wharf', 'type': 'Food & Shopping', 'rating': '4.6', 'distance': '1.2 km'},
    {'name': 'Alcatraz Island', 'type': 'Historic', 'rating': '4.7', 'distance': '3.8 km'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Simulated Map Background
          _buildMapBackground(),
          
          // Search Bar overlay
          Positioned(
            top: 50,
            left: AppConstants.paddingLarge,
            right: AppConstants.paddingLarge,
            child: _buildSearchBar(),
          ),
          
          // Quick filter chips
          Positioned(
             top: 110,
             left: 0,
             right: 0,
             child: _buildFilterChips(),
          ),

          // Draggable Bottom Sheet for places
          _buildPlacesSheet(),
        ],
      ),
    );
  }

  Widget _buildMapBackground() {
    return Container(
      color: AppColors.backgroundLight,
      child: Stack(
        children: [
          // Simulate routes and terrain for UI purposes
          Positioned.fill(
            child: CustomPaint(
              painter: MapRoutePainter(),
            ),
          ),
          // Simulate Pins
          Positioned(
            top: 300,
            left: 150,
            child: _buildMapPin(Icons.camera_alt, AppColors.sunsetOrange, true),
          ),
          Positioned(
            top: 450,
            left: 280,
            child: _buildMapPin(Icons.restaurant, AppColors.primaryTeal, false),
          ),
          Positioned(
            top: 250,
            left: 280,
            child: _buildMapPin(Icons.account_balance, AppColors.primaryBlue, false),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPin(IconData icon, Color color, bool isSelected) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 10,
                spreadRadius: isSelected ? 4 : 0,
              ),
            ],
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Icon(icon, color: Colors.white, size: isSelected ? 24 : 16),
        ),
        if (isSelected)
          Container(
             width: 2,
             height: 10,
             color: color,
          )
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusCircular),
        boxShadow: [
          BoxShadow(
             color: Colors.black.withOpacity(0.1),
             blurRadius: 10,
             offset: const Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search area...',
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
          ),
          prefixIcon: IconButton(
             icon: const Icon(Icons.arrow_back),
             onPressed: () => Navigator.pop(context),
          ),
          suffixIcon: const Icon(Icons.search, color: AppColors.primaryBlue),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Attractions', 'Restaurants', 'Hotels'];
    return SizedBox(
       height: 40,
       child: ListView.builder(
         scrollDirection: Axis.horizontal,
         padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
         itemCount: filters.length,
         itemBuilder: (context, index) {
            final isSelected = index == 0;
            return Padding(
               padding: const EdgeInsets.only(right: 8),
               child: FilterChip(
                 label: Text(filters[index]),
                 selected: isSelected,
                 onSelected: (_) {},
                 backgroundColor: Theme.of(context).colorScheme.surface,
                 selectedColor: AppColors.primaryBlue,
                 labelStyle: TextStyle(
                   color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface,
                 ),
                 showCheckmark: false,
                 shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                       color: isSelected ? Colors.transparent : Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
                    )
                 ),
               ),
            );
         },
       ),
    );
  }

  Widget _buildPlacesSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.3,
      minChildSize: 0.1,
      maxChildSize: 0.8,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConstants.borderRadiusLarge)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Handle
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Nearby Places', style: Theme.of(context).textTheme.titleLarge),
                    const Text('3 results', style: TextStyle(color: AppColors.primaryBlue)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingLarge),
                  itemCount: _places.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final place = _places[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.place, color: AppColors.primaryBlue),
                      ),
                      title: Text(place['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(place['type']),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, size: 14, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text('${place['rating']} • ${place['distance']}'),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.directions),
                        color: AppColors.primaryBlue,
                        onPressed: () {},
                        style: IconButton.styleFrom(backgroundColor: AppColors.primaryBlue.withOpacity(0.1)),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Simple CustomPainter to simulate map routes
class MapRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(100, 200)
      ..quadraticBezierTo(200, 100, 300, 300)
      ..quadraticBezierTo(150, 400, 200, 500);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
