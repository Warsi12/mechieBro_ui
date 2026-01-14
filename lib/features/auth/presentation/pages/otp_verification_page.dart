import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mechie_bro/core/constants/app_theme.dart';

class OtpVerificationPage extends StatefulWidget {
  final String phoneNumber;
  final Widget destinationPage;

  const OtpVerificationPage({
    super.key,
    required this.phoneNumber,
    required this.destinationPage,
  });

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _verifyOtp() {
    // Mock Validation: Allow any 4 digits
    String otp = _controllers.map((c) => c.text).join();
    if (otp.length == 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('OTP Verified Successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      
      // Navigate to Destination (Profile or Bookings), removing Auth stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => widget.destinationPage),
        (route) => route.isFirst, // Keep Landing Page? Or just clear all? Let's keep First (Home) basically.
        // Actually, user flow: Landing -> Profile -> Login -> OTP -> Profile.
        // If we remove until first, we lose the previous stack?
        // Wait, if I go Login -> OTP -> Profile, I want to be on Profile Page. 
        // If I back from Profile Page, where should I go? Landing Page? Yes.
      );
    } else {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 4-digit OTP'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBackgroundColor,
      body: Column(
        children: [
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
                   'Verify OTP',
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
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                   const SizedBox(height: 32),
                   Text(
                    'Enter the 4-digit code sent to \n${widget.phoneNumber}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.5
                    ),
                   ),
                   const SizedBox(height: 48),
                   
                   // OTP Inputs
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                     children: List.generate(4, (index) => SizedBox(
                       width: 60,
                       child: TextFormField(
                         controller: _controllers[index],
                         focusNode: _focusNodes[index],
                         keyboardType: TextInputType.number,
                         textAlign: TextAlign.center,
                         style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                         maxLength: 1,
                         inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                         decoration: InputDecoration(
                           counterText: '',
                           enabledBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(12),
                             borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                           ),
                           focusedBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(12),
                             borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
                           ),
                           filled: true,
                           fillColor: Colors.white,
                         ),
                         onChanged: (value) {
                           if (value.isNotEmpty && index < 3) {
                             _focusNodes[index + 1].requestFocus();
                           } else if (value.isEmpty && index > 0) {
                             _focusNodes[index - 1].requestFocus();
                           }
                           if (value.isNotEmpty && index == 3) {
                             // Auto verify? Or let user press button
                             FocusScope.of(context).unfocus();
                           }
                         },
                       ),
                     )),
                   ),
                   
                   const SizedBox(height: 48),
                   ElevatedButton(
                      onPressed: _verifyOtp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Verify & Proceed',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}
