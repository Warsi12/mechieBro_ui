import 'package:flutter/material.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/mechanics/presentation/pages/emergency_page.dart';
import 'package:mechie_bro/features/mechanics/presentation/pages/service_selection_page.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/animated_card.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/entry_animation.dart';
import 'package:mechie_bro/features/auth/presentation/pages/login_page.dart';
import 'package:mechie_bro/features/auth/presentation/pages/profile_page.dart';
import 'package:mechie_bro/features/mechanics/presentation/pages/my_bookings_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Gradient Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30),
            decoration: const BoxDecoration(
              gradient: AppTheme.primaryGradient, // Use Gradient
            ),
            child: const Column(
              children: [
                Text(
                  'MechieBro',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                ),
                 SizedBox(height: 8),
                Text(
                  'Available 24/7',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
                  // Location Row
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Gradient Icon approach (Masking) or just Primary Color
                      // User asked for "little gradient" in icons except second page two icons?
                      // Wait, "In whole app except for this two icons on second page instead of using [plain orang use a little gradient in color"
                      // This means the big cards SHOULD have gradient? Or text? 
                      // Actually let's just make the Main Cards beautiful.
                      Icon(Icons.location_on, color: AppTheme.primaryColor, size: 20),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Using your current location',
                          style: TextStyle(
                            color: AppTheme.textDim, 
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'How can we help you today?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: AppTheme.textDark,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // NEW: My Dashboard Card
                  EntryAnimation(
                    delay: const Duration(milliseconds: 100),
                    child: _buildDashboardCard(context),
                  ),
                  const SizedBox(height: 24),

                  // Emergency Option
                  EntryAnimation(
                    delay: const Duration(milliseconds: 200),
                    child: _buildOptionCard(
                      context,
                      title: 'Emergency Help',
                      subtitle: 'Get immediate assistance',
                      icon: Icons.error_outline,
                      imagePath: 'assets/images/emergency_bg.png', 
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const EmergencyPage()),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Schedule Option
                  EntryAnimation(
                     delay: const Duration(milliseconds: 400),
                     child: _buildOptionCard(
                      context,
                      title: 'Schedule a Service',
                      subtitle: 'Book routine maintenance',
                      icon: Icons.calendar_today,
                      imagePath: 'assets/images/schedule_bg.png', 
                      isSecondary: true,
                      onTap: () {
                         Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ServiceSelectionPage()),
                        );
                      },
                    ),
                  ),
                  // Spacer and footer removed/simplified since we have the header now
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildDashboardCard(BuildContext context) {
    return AnimatedCard(
      onTap: () {}, // Tap handled by individual icons
      // Fixed height removed to prevent overflow
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24), // Increased vertical padding
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDashboardIcon(context, Icons.person, 'Profile', onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage(destinationPage: ProfilePage())));
              }),
              _buildDashboardIcon(context, Icons.calendar_month, 'Bookings', onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage(destinationPage: MyBookingsPage())));
              }),
               _buildDashboardIcon(context, Icons.headset_mic, 'Support', onTap: () {}),
              _buildDashboardIcon(context, Icons.settings, 'Settings', onTap: () {}),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDashboardIcon(BuildContext context, IconData icon, String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient, // Use Gradient for premium look
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label, 
            style: const TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark
            )
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String imagePath,
    required VoidCallback onTap,
    bool isSecondary = false,
  }) {
    return AnimatedCard(
      onTap: onTap,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(imagePath), 
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            AppTheme.primaryColor.withOpacity(0.1), // Standardized Opacity
            BlendMode.lighten,
          ),
        ),
      ),
      builder: (context, isHovering) {
        return Stack(
        alignment: Alignment.center,
        children: [
           Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.0),
                  Colors.white.withOpacity(0.8),
                ],
              ),
            ),
          ),
          Container(
             decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white.withOpacity(0.05),
             ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          // Use Gradient for Primary Icon Container
                          gradient: AppTheme.primaryGradient, 
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                             BoxShadow(
                               color: AppTheme.primaryColor.withOpacity(0.3),
                               blurRadius: 10,
                               offset: const Offset(0, 4)
                             )
                           ]
                        ),
                        // User wants red background and white icon for both
                        child: Icon(
                          icon, 
                          color: Colors.white, 
                          size: 28
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87, 
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
      } 
    );
  }
}
