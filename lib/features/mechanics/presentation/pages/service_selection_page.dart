import 'package:flutter/material.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/mechanics/data/models/service_plan_model.dart';
import 'package:mechie_bro/features/mechanics/presentation/pages/service_booking_page.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/animated_card.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/entry_animation.dart';
import 'package:mechie_bro/features/auth/presentation/pages/login_page.dart';

class ServiceSelectionPage extends StatelessWidget {
  const ServiceSelectionPage({super.key});

  static const List<ServicePlan> plans = [
    ServicePlan(
      title: 'Basic Service',
      description: 'Essential checkup for smooth riding.',
      price: '₹29',
      features: ['Oil Change', 'Brake Check', 'Chain Lubing'],
    ),
    ServicePlan(
      title: 'Special Service',
      description: 'Recommended for quarterly maintenance.',
      price: '₹59',
      features: ['Basic +', 'Air Filter Clean', 'Spark Plug Check', 'Wash'],
    ),
    ServicePlan(
      title: 'Advanced Service',
      description: 'Complete overhaul for performance.',
      price: '₹99',
      features: ['Special +', 'Engine Tuning', 'Clutch Adjustment', 'Waxing'],
    ),
  ];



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
             child: Row(
               children: [
                 GestureDetector(
                   onTap: () => Navigator.pop(context),
                   child: Container(
                     padding: const EdgeInsets.all(8),
                     decoration: BoxDecoration(
                       color: Colors.white.withOpacity(0.2),
                       shape: BoxShape.circle
                     ),
                     child: const Icon(Icons.arrow_back, color: Colors.white),
                   ),
                 ),
                 const SizedBox(width: 16),
                 const Text(
                   'Select Plan',
                   style: TextStyle(
                     color: Colors.white,
                     fontSize: 24,
                     fontWeight: FontWeight.bold
                   ),
                 )
               ],
             ),
          ),
          


          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(24),
              itemCount: plans.length,
              separatorBuilder: (_, __) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                return EntryAnimation(
                  delay: Duration(milliseconds: index * 100),
                  child: _buildPlanCard(context, plans[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildPlanCard(BuildContext context, ServicePlan plan) {
    return AnimatedCard(
      // Height removed to fix overflow (auto-size)
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceBookingPage(selectedPlan: plan),
          ),
        );
      },
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      builder: (context, isHovering) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    plan.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  Text(
                    plan.price,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                plan.description,
                style: const TextStyle(
                  color: AppTheme.textDim,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: plan.features.map((feature) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  ),
                  child: Text(
                    feature,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                )).toList(),
              )
            ],
          ),
        );
      },
    );
  }
}
