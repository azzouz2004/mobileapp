// lib/screens/emergency_type_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_config.dart';
import '../services/location_service.dart';
import 'confirmation_screen.dart';

class EmergencyType {
  final String name;
  final IconData icon;
  final Color color;
  final String description;

  const EmergencyType({
    required this.name,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class EmergencyTypeScreen extends StatefulWidget {
  const EmergencyTypeScreen({super.key});

  @override
  State<EmergencyTypeScreen> createState() => _EmergencyTypeScreenState();
}

class _EmergencyTypeScreenState extends State<EmergencyTypeScreen>
    with SingleTickerProviderStateMixin {
  final LocationService _locationService = LocationService();
  String? _selectedType;
  bool _isLoading = false;
  late AnimationController _animController;

  final List<EmergencyType> emergencyTypes = const [
    EmergencyType(
      name: 'Medical',
      icon: Icons.local_hospital_rounded,
      color: Color(0xFFE53935),
      description: 'Ambulance · 123',
    ),
    EmergencyType(
      name: 'Police',
      icon: Icons.local_police_rounded,
      color: Color(0xFF1E88E5),
      description: 'Police · 122',
    ),
    EmergencyType(
      name: 'Fire',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFF6D00),
      description: 'Fire Dept · 180',
    ),
    EmergencyType(
      name: 'Other',
      icon: Icons.emergency_rounded,
      color: Color(0xFF8D6E63),
      description: 'General · 16000',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _onTypeTapped(String type) async {
    HapticFeedback.mediumImpact();
    setState(() {
      _selectedType = type;
      _isLoading = true;
    });

    try {
      final location = await _locationService.getCurrentLocation();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ConfirmationScreen(
            emergencyType: type,
            latitude: location.latitude,
            longitude: location.longitude,
            address: location.address,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Location error: ${e.toString()}'),
          backgroundColor: const Color(0xFFE53935),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppConfig.backgroundColor),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(AppConfig.cardColor),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.08),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select Type',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 13,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const Text(
                        'EMERGENCY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'What kind of emergency are you experiencing?',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Emergency Type Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: emergencyTypes.length,
                  itemBuilder: (context, index) {
                    final type = emergencyTypes[index];
                    final isSelected = _selectedType == type.name;
                    final isLoading = isSelected && _isLoading;

                    return AnimatedBuilder(
                      animation: _animController,
                      builder: (context, child) {
                        final delay = index * 0.15;
                        final animValue = Curves.easeOutCubic.transform(
                          (_animController.value - delay).clamp(0.0, 1.0) /
                              (1 - delay).clamp(0.01, 1.0),
                        );
                        return Transform.translate(
                          offset: Offset(0, 30 * (1 - animValue)),
                          child: Opacity(
                            opacity: animValue,
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
                        onTap:
                            _isLoading ? null : () => _onTypeTapped(type.name),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? type.color.withOpacity(0.2)
                                : const Color(AppConfig.cardColor),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? type.color.withOpacity(0.6)
                                  : Colors.white.withOpacity(0.08),
                              width: isSelected ? 2 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: type.color.withOpacity(0.3),
                                      blurRadius: 20,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : [],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (isLoading)
                                SizedBox(
                                  width: 52,
                                  height: 52,
                                  child: CircularProgressIndicator(
                                    color: type.color,
                                    strokeWidth: 3,
                                  ),
                                )
                              else
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: type.color.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Icon(
                                    type.icon,
                                    color: type.color,
                                    size: 36,
                                  ),
                                ),
                              const SizedBox(height: 14),
                              Text(
                                type.name.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                type.description,
                                style: TextStyle(
                                  color: type.color.withOpacity(0.8),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Location status indicator
            if (_isLoading)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(AppConfig.cardColor),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'Detecting your location...',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
