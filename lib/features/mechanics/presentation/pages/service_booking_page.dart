import 'package:flutter/material.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';
import 'package:mechie_bro/features/mechanics/data/models/service_plan_model.dart';
import 'package:mechie_bro/features/mechanics/presentation/pages/booking_summary_page.dart';
import 'package:mechie_bro/features/mechanics/presentation/widgets/entry_animation.dart';

class ServiceBookingPage extends StatefulWidget {
  final ServicePlan selectedPlan;

  const ServiceBookingPage({super.key, required this.selectedPlan});

  @override
  State<ServiceBookingPage> createState() => _ServiceBookingPageState();
}

class _ServiceBookingPageState extends State<ServiceBookingPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final TextEditingController _bikeModelController = TextEditingController();
  final TextEditingController _bikeNumberController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _locationController = TextEditingController(text: "Using Current Location"); 
  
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
                   'Enter Details',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Selected Plan Info
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.selectedPlan.title,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primaryColor),
                          ),
                          Text(
                            widget.selectedPlan.price,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    const Text("Bike Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    EntryAnimation(
                      delay: const Duration(milliseconds: 100),
                      child: _buildTextField(
                        controller: _bikeModelController,
                        label: 'Bike Model',
                        icon: Icons.motorcycle,
                      ),
                    ),
                    const SizedBox(height: 16),
                    EntryAnimation(
                      delay: const Duration(milliseconds: 200),
                      child: _buildTextField(
                        controller: _bikeNumberController,
                        label: 'Vehicle Number',
                        icon: Icons.pin_invoke,
                      ),
                    ),

                    const SizedBox(height: 32),
                    const Text("Contact Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    EntryAnimation(
                      delay: const Duration(milliseconds: 300),
                      child: _buildTextField(
                        controller: _nameController,
                        label: 'Your Name',
                        icon: Icons.person,
                      ),
                    ),
                    const SizedBox(height: 16),
                    EntryAnimation(
                      delay: const Duration(milliseconds: 400),
                      child: _buildTextField(
                        controller: _phoneController,
                        label: 'Phone Number',
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                    const SizedBox(height: 16),
                    EntryAnimation(
                       delay: const Duration(milliseconds: 500),
                       child: _buildTextField(
                        controller: _locationController,
                        label: 'Location',
                        icon: Icons.location_on,
                        readOnly: true, // Simplified for now
                      ),
                    ),

                    const SizedBox(height: 48),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                           backgroundColor: AppTheme.primaryColor,
                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                           elevation: 5,
                           shadowColor: AppTheme.primaryColor.withOpacity(0.4),
                        ),
                        onPressed: _submit,
                        child: const Text(
                          'Confirm Schedule',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool readOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.primaryColor),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Navigate to Summary
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BookingSummaryPage(
            plan: widget.selectedPlan,
            formData: {
              'bikeModel': _bikeModelController.text,
              'bikeNumber': _bikeNumberController.text,
              'name': _nameController.text,
              'phone': _phoneController.text,
              'location': _locationController.text,
            },
          ),
        ),
      );
    }
  }
}
