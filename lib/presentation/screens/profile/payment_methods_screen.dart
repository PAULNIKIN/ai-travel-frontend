import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/app_state.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  List<dynamic> _methods = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchMethods();
  }

  Future<void> _fetchMethods() async {
    setState(() => _isLoading = true);
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/payments/${AppState.currentUserEmail}'),
        headers: ApiService.headers,
      );
      if (response.statusCode == 200) {
        setState(() => _methods = jsonDecode(response.body));
      }
    } catch (e) {
      debugPrint('Error fetching payments: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _addCard() async {
    // Basic dialog for mock "add card"
    String type = 'Visa';
    final numberController = TextEditingController();
    final expiryController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: type,
              items: ['Visa', 'Mastercard'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (v) => type = v!,
              decoration: const InputDecoration(labelText: 'Card Type'),
            ),
            TextField(controller: numberController, decoration: const InputDecoration(labelText: 'Card Number (Last 4)')),
            TextField(controller: expiryController, decoration: const InputDecoration(labelText: 'Expiry (MM/YY)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final newCard = {
                'type': type,
                'last4': numberController.text.length > 4 ? numberController.text.substring(numberController.text.length - 4) : numberController.text,
                'expiry': expiryController.text,
              };
              await http.post(
                Uri.parse('${ApiService.baseUrl}/payments/${AppState.currentUserEmail}'),
                headers: ApiService.headers,
                body: jsonEncode(newCard),
              );
              if (mounted) {
                 Navigator.pop(context);
                 _fetchMethods();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Methods')),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            children: [
              const Text('Your Cards', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              ..._methods.map((m) => _buildCard(context, m)),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _addCard,
                icon: const Icon(Icons.add),
                label: const Text('Add New Card'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildCard(BuildContext context, Map<String, dynamic> method) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.primaryBlue.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(method['type'] == 'Visa' ? Icons.credit_card : Icons.credit_card_off, color: AppColors.primaryBlue),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${method['type']} **** ${method['last4']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('Expires ${method['expiry']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          if (method['isDefault'] == true)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: const Text('Default', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }
}
