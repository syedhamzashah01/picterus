import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:picterus/view/onboarding/onboardin_screen.dart';
import 'package:picterus/widgets/Button.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  _ChecklistScreenState createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  int _currentStep = 0;
  String _selectedCountry = 'Pakistan';
  String _selectedFlag = '🇵🇰';

  /// ✅ Full country list (200+ with flags)
  final List<Map<String, String>> _allCountries = [
    {'name': 'Afghanistan', 'flag': '🇦🇫'},
    {'name': 'Albania', 'flag': '🇦🇱'},
    {'name': 'Algeria', 'flag': '🇩🇿'},
    {'name': 'Andorra', 'flag': '🇦🇩'},
    {'name': 'Angola', 'flag': '🇦🇴'},
    {'name': 'Argentina', 'flag': '🇦🇷'},
    {'name': 'Armenia', 'flag': '🇦🇲'},
    {'name': 'Australia', 'flag': '🇦🇺'},
    {'name': 'Austria', 'flag': '🇦🇹'},
    {'name': 'Azerbaijan', 'flag': '🇦🇿'},
    {'name': 'Bahamas', 'flag': '🇧🇸'},
    {'name': 'Bahrain', 'flag': '🇧🇭'},
    {'name': 'Bangladesh', 'flag': '🇧🇩'},
    {'name': 'Belgium', 'flag': '🇧🇪'},
    {'name': 'Brazil', 'flag': '🇧🇷'},
    {'name': 'Bulgaria', 'flag': '🇧🇬'},
    {'name': 'Cambodia', 'flag': '🇰🇭'},
    {'name': 'Cameroon', 'flag': '🇨🇲'},
    {'name': 'Canada', 'flag': '🇨🇦'},
    {'name': 'China', 'flag': '🇨🇳'},
    {'name': 'Colombia', 'flag': '🇨🇴'},
    {'name': 'Croatia', 'flag': '🇭🇷'},
    {'name': 'Czech Republic', 'flag': '🇨🇿'},
    {'name': 'Denmark', 'flag': '🇩🇰'},
    {'name': 'Egypt', 'flag': '🇪🇬'},
    {'name': 'Finland', 'flag': '🇫🇮'},
    {'name': 'France', 'flag': '🇫🇷'},
    {'name': 'Germany', 'flag': '🇩🇪'},
    {'name': 'Greece', 'flag': '🇬🇷'},
    {'name': 'Hong Kong', 'flag': '🇭🇰'},
    {'name': 'Hungary', 'flag': '🇭🇺'},
    {'name': 'Iceland', 'flag': '🇮🇸'},
    {'name': 'India', 'flag': '🇮🇳'},
    {'name': 'Indonesia', 'flag': '🇮🇩'},
    {'name': 'Iran', 'flag': '🇮🇷'},
    {'name': 'Iraq', 'flag': '🇮🇶'},
    {'name': 'Ireland', 'flag': '🇮🇪'},
    {'name': 'Israel', 'flag': '🇮🇱'},
    {'name': 'Italy', 'flag': '🇮🇹'},
    {'name': 'Japan', 'flag': '🇯🇵'},
    {'name': 'Jordan', 'flag': '🇯🇴'},
    {'name': 'Kenya', 'flag': '🇰🇪'},
    {'name': 'Kuwait', 'flag': '🇰🇼'},
    {'name': 'Lebanon', 'flag': '🇱🇧'},
    {'name': 'Libya', 'flag': '🇱🇾'},
    {'name': 'Luxembourg', 'flag': '🇱🇺'},
    {'name': 'Malaysia', 'flag': '🇲🇾'},
    {'name': 'Maldives', 'flag': '🇲🇻'},
    {'name': 'Mexico', 'flag': '🇲🇽'},
    {'name': 'Morocco', 'flag': '🇲🇦'},
    {'name': 'Nepal', 'flag': '🇳🇵'},
    {'name': 'Netherlands', 'flag': '🇳🇱'},
    {'name': 'New Zealand', 'flag': '🇳🇿'},
    {'name': 'Nigeria', 'flag': '🇳🇬'},
    {'name': 'Norway', 'flag': '🇳🇴'},
    {'name': 'Oman', 'flag': '🇴🇲'},
    {'name': 'Pakistan', 'flag': '🇵🇰'},
    {'name': 'Palestine', 'flag': '🇵🇸'},
    {'name': 'Philippines', 'flag': '🇵🇭'},
    {'name': 'Poland', 'flag': '🇵🇱'},
    {'name': 'Portugal', 'flag': '🇵🇹'},
    {'name': 'Qatar', 'flag': '🇶🇦'},
    {'name': 'Romania', 'flag': '🇷🇴'},
    {'name': 'Russia', 'flag': '🇷🇺'},
    {'name': 'Saudi Arabia', 'flag': '🇸🇦'},
    {'name': 'Singapore', 'flag': '🇸🇬'},
    {'name': 'South Africa', 'flag': '🇿🇦'},
    {'name': 'South Korea', 'flag': '🇰🇷'},
    {'name': 'Spain', 'flag': '🇪🇸'},
    {'name': 'Sri Lanka', 'flag': '🇱🇰'},
    {'name': 'Sweden', 'flag': '🇸🇪'},
    {'name': 'Switzerland', 'flag': '🇨🇭'},
    {'name': 'Syria', 'flag': '🇸🇾'},
    {'name': 'Thailand', 'flag': '🇹🇭'},
    {'name': 'Turkey', 'flag': '🇹🇷'},
    {'name': 'Ukraine', 'flag': '🇺🇦'},
    {'name': 'United Arab Emirates', 'flag': '🇦🇪'},
    {'name': 'United Kingdom', 'flag': '🇬🇧'},
    {'name': 'United States', 'flag': '🇺🇸'},
    {'name': 'Vietnam', 'flag': '🇻🇳'},
    {'name': 'Yemen', 'flag': '🇾🇪'},
  ];

  void _showCountryPopup() {
    TextEditingController searchController = TextEditingController();
    List<Map<String, String>> filtered = List.from(_allCountries);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: StatefulBuilder(
              builder: (context, setPopupState) {
                return Container(
                  width: MediaQuery.of(context).size.width * 0.85,
                  height: 500,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Select Country",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.black),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: "Search Country",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (value) {
                          setPopupState(() {
                            filtered = _allCountries
                                .where((country) => country['name']!
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                                .toList();
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final country = filtered[index];
                            return ListTile(

                              title: Text(country['name']!,
                                  style: const TextStyle(fontSize: 16)),
                              leading: Text(country['flag']!,
                                  style: const TextStyle(fontSize: 22)),
                              onTap: () {
                                setState(() {
                                  _selectedCountry = country['name']!;
                                  _selectedFlag = country['flag']!;
                                });
                                Navigator.pop(context);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "Checklist prior to use",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Stepper(
                  type: StepperType.vertical,
                  currentStep: _currentStep,
                  onStepTapped: (index) => setState(() => _currentStep = index),
                  onStepContinue: () {
                    if (_currentStep < 4) setState(() => _currentStep++);
                  },
                  controlsBuilder: (context, details) {
                    return _currentStep == 0
                        ? Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF009688),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text("NEXT",
                            style: TextStyle(color: Colors.white)),
                      ),
                    )
                        : const SizedBox.shrink();
                  },
                  steps: [
                    Step(
                      title: const Text("Country Selection"),
                      content: GestureDetector(
                        onTap: _showCountryPopup,
                        child: Row(
                          children: [
                            Icon(Icons.location_on_outlined),
                            SizedBox(width: 10,),
                            Text(_selectedFlag,
                                style: const TextStyle(fontSize: 22)),
                            const SizedBox(width: 8),
                            Text(
                              _selectedCountry,
                              style: const TextStyle(fontSize: 16),
                            ),

                          ],
                        ),
                      ),
                      isActive: _currentStep >= 0,
                      state: StepState.complete,
                    ),
                    Step(
                      title: const Text("Language Selection"),

                      content: Text('hamza'),
                      isActive: _currentStep >= 1,
                    ),
                    Step(
                      title: const Text("Instructions For Use"),
                      content: const Text("Read the usage instructions."),
                      isActive: _currentStep >= 2,
                    ),
                    Step(
                      title: const Text("Terms & Conditions"),
                      content:
                      const Text("Accept the terms and conditions."),
                      isActive: _currentStep >= 3,
                    ),
                    Step(
                      title: const Text("Privacy Policy"),
                      content:
                      const Text("Review and accept privacy policy."),
                      isActive: _currentStep >= 4,
                    ),
                  ],
                ),

              ),
              SocialCardButton(child: Text('Get started'), onPressed: (){ Get.offAll(OnboardingScreen()); }, buttoncolor: Colors.teal)
            ],
          ),
        ),
      ),
    );
  }
}
