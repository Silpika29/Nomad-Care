import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/location_permission_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/doctor_search/presentation/screens/symptom_search_screen.dart';
import '../../features/doctor_search/presentation/screens/doctors_near_you_screen.dart';
import '../../features/doctor_search/presentation/screens/doctor_profile_screen.dart';
import '../../features/doctor_search/presentation/screens/book_appointment_screen.dart';
import '../../features/emergency/presentation/screens/emergency_screen.dart';
import '../../features/translator/presentation/screens/translate_screen.dart';
import '../../features/doctor_search/presentation/screens/rate_visit_screen.dart';
import '../../features/admin/presentation/screens/language_verification_screen.dart';
import '../../features/admin/presentation/screens/license_verification_screen.dart';
import '../../features/admin/presentation/screens/pricing_audit_screen.dart';
import '../../features/admin/presentation/screens/fraud_detection_screen.dart';
import '../../features/admin/presentation/screens/user_reports_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/location-permission',
        builder: (context, state) => const LocationPermissionScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/symptom-search',
        builder: (context, state) => const SymptomSearchScreen(),
      ),
      GoRoute(
        path: '/doctors-near-you',
        builder: (context, state) => const DoctorsNearYouScreen(),
      ),
      GoRoute(
        path: '/doctor-profile',
        builder: (context, state) {
          final name = state.uri.queryParameters['name'] ?? 'Dr. Sofia Mendes';
          final specialty = state.uri.queryParameters['specialty'] ?? 'General Practitioner';
          final imageUrl = state.uri.queryParameters['imageUrl'] ?? '';
          final fee = int.tryParse(state.uri.queryParameters['fee'] ?? '') ?? 45;
          final rating = double.tryParse(state.uri.queryParameters['rating'] ?? '') ?? 4.9;
          final languages = (state.uri.queryParameters['languages'] ?? 'EN,PT').split(',');
          final experience = state.uri.queryParameters['experience'] ?? '8 years exp';
          
          return DoctorProfileScreen(
            name: name,
            specialty: specialty,
            imageUrl: imageUrl,
            fee: fee,
            rating: rating,
            languages: languages,
            experience: experience,
          );
        },
      ),
      GoRoute(
        path: '/book-appointment',
        builder: (context, state) {
          final name = state.uri.queryParameters['name'] ?? 'Dr. Sarah Chen';
          final specialty = state.uri.queryParameters['specialty'] ?? 'General Practitioner';
          final imageUrl = state.uri.queryParameters['imageUrl'] ?? '';
          final fee = int.tryParse(state.uri.queryParameters['fee'] ?? '') ?? 28;
          final rating = double.tryParse(state.uri.queryParameters['rating'] ?? '') ?? 4.9;
          final reviewsCount = int.tryParse(state.uri.queryParameters['reviewsCount'] ?? '') ?? 120;
          
          return BookAppointmentScreen(
            name: name,
            specialty: specialty,
            imageUrl: imageUrl,
            fee: fee,
            rating: rating,
            reviewsCount: reviewsCount,
          );
        },
      ),
      GoRoute(
        path: '/emergency',
        builder: (context, state) => const EmergencyScreen(),
      ),
      GoRoute(
        path: '/translate',
        builder: (context, state) => const TranslateScreen(),
      ),
      GoRoute(
        path: '/rate-visit',
        builder: (context, state) {
          final name = state.uri.queryParameters['name'] ?? 'Dr. Sofia Mendes';
          final imageUrl = state.uri.queryParameters['imageUrl'] ?? '';
          return RateVisitScreen(
            name: name,
            imageUrl: imageUrl,
          );
        },
      ),
      GoRoute(
        path: '/admin-verification',
        builder: (context, state) => const LanguageVerificationScreen(),
      ),
      GoRoute(
        path: '/license-verification',
        builder: (context, state) => const LicenseVerificationScreen(),
      ),
      GoRoute(
        path: '/pricing-audit',
        builder: (context, state) => const PricingAuditScreen(),
      ),
      GoRoute(
        path: '/fraud-detection',
        builder: (context, state) => const FraudDetectionScreen(),
      ),
      GoRoute(
        path: '/user-reports',
        builder: (context, state) => const UserReportsScreen(),
      ),
    ],
  );
});
