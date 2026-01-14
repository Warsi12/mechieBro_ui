import 'package:flutter/material.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/animated_card.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/entry_animation.dart';

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});

  Future<void> _launchTypebot() async {
    const url = 'https://typebot.co/mechie-bro-m0x3nxh';
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBackgroundColor,
      // No AppBar, Custom Gradient Header
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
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
                   'Emergency Services',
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Please select your issue to begin automated diagnosis.',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppTheme.textDim,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        EntryAnimation(
                          delay: const Duration(milliseconds: 100),
                          child: _buildIssueCard(
                            context,
                            title: 'Puncture',
                            subtitle: 'Flat tire repair or replacement',
                            icon: Icons.tire_repair_rounded,
                          ),
                        ),
                        const SizedBox(height: 16),
                        EntryAnimation(
                          delay: const Duration(milliseconds: 200),
                          child: _buildIssueCard(
                            context,
                            title: 'Vehicle Won\'t Start',
                            subtitle: 'Battery jumpstart or ignition',
                            icon: Icons.bolt_rounded,
                          ),
                        ),
                        const SizedBox(height: 16),
                        EntryAnimation(
                          delay: const Duration(milliseconds: 300),
                          child: _buildIssueCard(
                            context,
                            title: 'Empty Fuel Tank',
                            subtitle: 'Emergency fuel delivery',
                            icon: Icons.local_gas_station_rounded,
                          ),
                        ),
                        const SizedBox(height: 16),
                         EntryAnimation(
                          delay: const Duration(milliseconds: 400),
                          child: _buildIssueCard(
                            context,
                            title: 'Breakdown / Towing',
                            subtitle: 'Major mechanical issues',
                            icon: Icons.car_crash_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return AnimatedCard(
      height: 90, 
      onTap: _launchTypebot, 
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12), 
        border: Border.all(color: Colors.grey.withOpacity(0.15)), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03), 
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      builder: (context, isHovering) {
        return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          children: [
            // Minimalist Icon Container
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F7), 
                borderRadius: BorderRadius.circular(10), 
              ),
              child: Icon(icon, color: Colors.black87, size: 26),
            ),
            const SizedBox(width: 20),
            
            // Text Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700, 
                      color: Color(0xFF1A1A1A), 
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
            
            // Action Icon (Hover Animation)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(8),
               decoration: BoxDecoration(
                color: isHovering ? AppTheme.primaryColor : Colors.transparent, // Fill on Hover
                shape: BoxShape.circle,
                border: Border.all(
                  color: isHovering ? AppTheme.primaryColor : Colors.grey.withOpacity(0.2)
                ),
              ),
              child: Icon(
                Icons.arrow_forward, 
                color: isHovering ? Colors.white : Colors.black54, // Change color on Hover
                size: 14
              ),
            )
          ],
        ),
      );
      }
    );
  }
}

