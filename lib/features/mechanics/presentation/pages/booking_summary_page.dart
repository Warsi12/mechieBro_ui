import 'package:flutter/material.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/mechanics/data/models/service_plan_model.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/entry_animation.dart';

class BookingSummaryPage extends StatelessWidget {
  final ServicePlan plan;
  final Map<String, String> formData;

  const BookingSummaryPage({
    super.key,
    required this.plan,
    required this.formData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBackgroundColor,
      body: Column(
        children: [
          // Gradient Header
          Container(
             padding: const EdgeInsets.only(top: 60, bottom: 20, left: 24, right: 24),
             decoration: const BoxDecoration(
               gradient: AppTheme.primaryGradient,
             ),
             child: const Center(
               child: Text(
                 'Booking Confirmed',
                 style: TextStyle(
                   color: Colors.white,
                   fontSize: 24,
                   fontWeight: FontWeight.bold
                 ),
               ),
             ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: EntryAnimation(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 64),
                      const SizedBox(height: 16),
                      const Text(
                        'Thank you!',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const Text(
                        'Your service has been scheduled.',
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 32),
                      
                      _buildDetailRow('Plan', plan.title),
                      _buildDetailRow('Price', plan.price),
                      const Divider(height: 32),
                      _buildDetailRow('Bike Model', formData['bikeModel'] ?? ''),
                      _buildDetailRow('Bike Number', formData['bikeNumber'] ?? ''),
                      _buildDetailRow('User Name', formData['name'] ?? ''),
                      _buildDetailRow('Contact', formData['phone'] ?? ''),
                      const SizedBox(height: 8),
                      // Just simple location display for MVP
                       Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Location",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          Expanded(
                            child: Text(
                              formData['location'] ?? 'Current Location',
                              textAlign: TextAlign.end,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
               width: double.infinity,
               child: ElevatedButton(
                 style: ElevatedButton.styleFrom(
                   backgroundColor: AppTheme.primaryColor,
                   padding: const EdgeInsets.symmetric(vertical: 18),
                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                 ),
                 onPressed: () {
                   // Pop until Landing Page
                   Navigator.of(context).popUntil((route) => route.isFirst);
                 }, 
                 child: const Text('Back to Home', style: TextStyle(color: Colors.white, fontSize: 16)),
               ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
