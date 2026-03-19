import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan New Trip'),
        centerTitle: true,
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 2) {
            setState(() {
              _currentStep += 1;
            });
          } else {
             // Generate Itinerary Action
             ScaffoldMessenger.of(context).showSnackBar(
               const SnackBar(content: Text('AI is generating your itinerary...')),
             );
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() {
              _currentStep -= 1;
            });
          } else {
             Navigator.pop(context);
          }
        },
        controlsBuilder: (context, details) {
           return Padding(
             padding: const EdgeInsets.only(top: AppConstants.paddingLarge),
             child: Row(
               children: [
                 Expanded(
                   child: ElevatedButton(
                     onPressed: details.onStepContinue,
                     style: ElevatedButton.styleFrom(
                       backgroundColor: AppColors.primaryBlue,
                       foregroundColor: Colors.white,
                       padding: const EdgeInsets.symmetric(vertical: 16),
                     ),
                     child: Text(_currentStep == 2 ? 'Generate Itinerary' : 'Continue', style: const TextStyle(fontWeight: FontWeight.bold)),
                   ),
                 ),
                 const SizedBox(width: 16),
                 Expanded(
                   child: OutlinedButton(
                     onPressed: details.onStepCancel,
                     style: OutlinedButton.styleFrom(
                       padding: const EdgeInsets.symmetric(vertical: 16),
                     ),
                     child: Text(_currentStep == 0 ? 'Cancel' : 'Back'),
                   ),
                 ),
               ],
             ),
           );
        },
        steps: [
          Step(
            title: const Text('Destination'),
            content: _buildDestinationStep(),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: const Text('Dates & Travelers'),
            content: _buildDatesStep(),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: const Text('Budget & Interests'),
            content: _buildPreferencesStep(),
            isActive: _currentStep >= 2,
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationStep() {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: 'Where do you want to go?',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
            ),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
          ),
        ),
        const SizedBox(height: 16),
        // Popular Suggestions
        SizedBox(
           height: 40,
           child: ListView(
             scrollDirection: Axis.horizontal,
             children: [
               ActionChip(label: const Text('Paris'), onPressed: () {}),
               const SizedBox(width: 8),
               ActionChip(label: const Text('Tokyo'), onPressed: () {}),
               const SizedBox(width: 8),
               ActionChip(label: const Text('New York'), onPressed: () {}),
             ],
           ),
        )
      ],
    );
  }

  Widget _buildDatesStep() {
     return Column(
      children: [
         ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
              side: BorderSide(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1)),
            ),
            leading: const Icon(Icons.date_range, color: AppColors.primaryBlue),
            title: const Text('Select Dates'),
            subtitle: const Text('Tap to choose your travel days'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
         ),
         const SizedBox(height: 16),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             const Text('Number of Travelers', style: TextStyle(fontWeight: FontWeight.bold)),
             Row(
               children: [
                 IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () {}),
                 const Text('2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                 IconButton(icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryBlue), onPressed: () {}),
               ],
             )
           ],
         )
      ],
     );
  }

  Widget _buildPreferencesStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         const Text('Select Budget', style: TextStyle(fontWeight: FontWeight.bold)),
         const SizedBox(height: 8),
         SegmentedButton<String>(
           segments: const [
             ButtonSegment(value: 'budget', label: Text('\$ Budget')),
             ButtonSegment(value: 'moderate', label: Text('\$\$ Moderate')),
             ButtonSegment(value: 'luxury', label: Text('\$\$\$ Luxury')),
           ],
           selected: const {'moderate'},
           onSelectionChanged: (Set<String> newSelection) {},
           style: ButtonStyle(
             backgroundColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
               if (states.contains(WidgetState.selected)) {
                 return AppColors.primaryBlue.withOpacity(0.2);
               }
               return Colors.transparent;
             }),
           ),
         ),
         const SizedBox(height: 24),
         const Text('Main Interests', style: TextStyle(fontWeight: FontWeight.bold)),
         const SizedBox(height: 8),
         Wrap(
           spacing: 8,
           runSpacing: 8,
           children: [
             FilterChip(label: const Text('Culture'), selected: true, onSelected: (_) {}),
             FilterChip(label: const Text('Food'), selected: true, onSelected: (_) {}),
             FilterChip(label: const Text('Adventure'), selected: false, onSelected: (_) {}),
             FilterChip(label: const Text('Relaxation'), selected: false, onSelected: (_) {}),
             FilterChip(label: const Text('Shopping'), selected: false, onSelected: (_) {}),
           ],
         )
      ],
    );
  }
}
