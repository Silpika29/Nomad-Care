import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          color: AppColors.surface,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/home');
                      }
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColors.onSurface,
                      size: 24,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Emergency',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.error,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24.0), // spacer balance
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 1. Pulsing SOS Button Section
              const Expanded(
                child: Center(
                  child: SosPulsingButton(),
                ),
              ),

              // 2. Emergency Action List
              Column(
                children: [
                  _buildEmergencyActionCard(
                    context,
                    icon: Icons.airport_shuttle, // ambulance equivalent icon
                    iconColor: AppColors.error,
                    iconBgColor: AppColors.errorContainer,
                    title: 'Call Ambulance',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Calling local ambulance dispatch (112/911)...'),
                          backgroundColor: AppColors.error,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12.0),
                  _buildEmergencyActionCard(
                    context,
                    icon: Icons.local_hospital,
                    iconColor: AppColors.primary,
                    iconBgColor: Color(0x1A1565C0), // 10% opacity primary
                    title: 'Nearest Hospital',
                    onTap: () {
                      context.push('/doctors-near-you');
                    },
                  ),
                  const SizedBox(height: 12.0),
                  _buildEmergencyActionCard(
                    context,
                    icon: Icons.support_agent,
                    iconColor: AppColors.secondary,
                    iconBgColor: Color(0x1A006876), // 10% opacity secondary
                    title: 'Tourist Medical Helpline',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Connecting to Tourist Medical Helpline...'),
                          backgroundColor: AppColors.secondary,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12.0),
                  _buildEmergencyActionCard(
                    context,
                    icon: Icons.my_location,
                    iconColor: AppColors.tertiary,
                    iconBgColor: Color(0x1A4B4E51), // 10% opacity tertiary
                    title: 'Share Live Location',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Sharing your live GPS location with emergency contacts...'),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyActionCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.headlineMd.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class SosPulsingButton extends StatefulWidget {
  const SosPulsingButton({super.key});

  @override
  State<SosPulsingButton> createState() => _SosPulsingButtonState();
}

class _SosPulsingButtonState extends State<SosPulsingButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rippleOpacityAnimation;

  Timer? _holdTimer;
  double _holdProgress = 0.0;
  bool _isHolding = false;
  static const int _holdDurationMs = 3000;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    _rippleOpacityAnimation = Tween<double>(begin: 0.8, end: 0.0).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _holdTimer?.cancel();
    super.dispose();
  }

  void _startHolding() {
    setState(() {
      _isHolding = true;
      _holdProgress = 0.0;
    });

    const int intervalMs = 50;
    _holdTimer = Timer.periodic(const Duration(milliseconds: intervalMs), (timer) {
      setState(() {
        _holdProgress += intervalMs / _holdDurationMs;
        if (_holdProgress >= 1.0) {
          _holdProgress = 1.0;
          _triggerEmergencyAlert();
          _stopHolding();
        }
      });
    });
  }

  void _stopHolding() {
    _holdTimer?.cancel();
    setState(() {
      _isHolding = false;
      _holdProgress = 0.0;
    });
  }

  void _triggerEmergencyAlert() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🚨 SOS Alert Activated! Message & location sent to emergency contacts.'),
        backgroundColor: AppColors.error,
        duration: Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTapDown: (_) => _startHolding(),
          onTapUp: (_) => _stopHolding(),
          onTapCancel: () => _stopHolding(),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer pulsing ripple ring 1
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Container(
                    width: 192 * (1.0 + 0.5 * _pulseController.value),
                    height: 192 * (1.0 + 0.5 * _pulseController.value),
                    decoration: BoxDecoration(
                      color: AppColors.error.withAlpha((_rippleOpacityAnimation.value * 0.2 * 255).round()),
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
              // Inner pulsing ripple ring 2
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Container(
                    width: 160 * _scaleAnimation.value,
                    height: 160 * _scaleAnimation.value,
                    decoration: BoxDecoration(
                      color: AppColors.error.withAlpha((0.15 * 255).round()),
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
              // Progress indicator border showing hold status
              if (_isHolding)
                SizedBox(
                  width: 140,
                  height: 140,
                  child: CircularProgressIndicator(
                    value: _holdProgress,
                    strokeWidth: 6.0,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    backgroundColor: Colors.transparent,
                  ),
                ),
              // Main Solid SOS Button
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.error.withAlpha((0.5 * 255).round()),
                      blurRadius: 20.0,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.emergency,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      'SOS',
                      style: AppTextStyles.headlineLgMobile.copyWith(
                        color: Colors.white,
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),
        Text(
          _isHolding
              ? 'Sending in ${(3.0 * (1.0 - _holdProgress)).toStringAsFixed(1)}s...'
              : 'Hold for 3 seconds to send alerts',
          style: AppTextStyles.bodySm.copyWith(
            color: AppColors.onSurfaceVariant,
            fontWeight: _isHolding ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
