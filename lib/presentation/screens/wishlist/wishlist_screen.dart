import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../core/app_state.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<dynamic> _wishlist = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchWishlist();
  }

  Future<void> _fetchWishlist() async {
     setState(() => _isLoading = true);
     try {
       final response = await http.get(
         Uri.parse('${ApiService.baseUrl}/wishlist/${AppState.currentUserEmail}'),
         headers: ApiService.headers,
       );

       if (response.statusCode == 200) {
         setState(() {
           _wishlist = jsonDecode(response.body);
         });
       }
     } catch (e) {
       debugPrint('Error fetching wishlist: $e');
     } finally {
       if (mounted) setState(() => _isLoading = false);
     }
  }

  Future<void> _removeItem(String id) async {
     try {
       final response = await http.delete(
         Uri.parse('${ApiService.baseUrl}/wishlist/${AppState.currentUserEmail}/$id'),
         headers: ApiService.headers,
       );

       if (response.statusCode == 200) {
         _fetchWishlist();
       }
     } catch (e) {
       debugPrint('Error removing item: $e');
     }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        centerTitle: true,
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : _wishlist.isEmpty
          ? const Center(child: Text('Your wishlist is empty'))
          : RefreshIndicator(
              onRefresh: _fetchWishlist,
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                itemCount: _wishlist.length,
                itemBuilder: (context, index) {
                  final item = _wishlist[index];
                  return _buildWishlistItem(
                    context,
                    id: item['id'] as String,
                    title: item['title'] as String,
                    location: item['location'] as String,
                    rating: item['rating'] as String,
                    price: item['price'] as String,
                    imageUrl: item['imageUrl'] as String,
                  );
                },
              ),
            ),
    );
  }

  Widget _buildWishlistItem(
    BuildContext context, {
    required String id,
    required String title,
    required String location,
    required String rating,
    required String price,
    required String imageUrl,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          Stack(
            children: [
              imageUrl.isNotEmpty 
                ? ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConstants.borderRadiusMedium)),
                    child: Image.network(
                      imageUrl,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withOpacity(0.1),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(AppConstants.borderRadiusMedium)),
                    ),
                    child: const Center(child: Icon(Icons.image, size: 40, color: AppColors.primaryBlue)),
                  ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                   padding: const EdgeInsets.all(8),
                   decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                   ),
                    child: IconButton(
                       icon: const Icon(Icons.favorite, color: AppColors.error, size: 18),
                       onPressed: () => _removeItem(id),
                    ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(price, style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 4),
                    Text(location, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6))),
                    const Spacer(),
                    const Icon(Icons.star, size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Text(rating, style: const TextStyle(fontWeight: FontWeight.bold)),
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
