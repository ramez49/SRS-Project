/// Central route name constants across all SAN3A features.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String roleSelection = '/role-selection';
  static const String welcomeAuth = '/welcome-auth';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp';
  static const String chooseCraft = '/provider/choose-craft';
  static const String providerHome = '/provider/home';
  static const String home = '/home';

  // Discovery & Search
  static const String search = '/search';
  static const String notifications = '/notifications';
  static const String categories = '/categories';
  static const String categoryTechnicians = '/categories/technicians';
  static const String myLocation = '/location';
  static const String selectLocation = '/location/select';

  // Details, AI Diagnosis & Inspection Flow
  static const String technicianDetails = '/technician';
  static const String reviews = '/reviews';
  static const String serviceDetails = '/service/details';
  static const String createRequest = '/request/create';
  static const String setBudget = '/booking/budget';
  static const String bookingConfirmed = '/booking/confirmed';
  static const String bookingDetails = '/booking/details';
  static const String invoiceSummary = '/invoice';
  static const String inspectionReport = '/booking/inspection';

  // Chat & Call
  static const String chatRoom = '/chat/room';
  static const String voiceCall = '/chat/call';

  // Account & Settings
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String settings = '/settings';
  static const String savedProviders = '/saved';
  static const String addresses = '/addresses';
  static const String helpSupport = '/support';
  static const String usageGuide = '/support/guide';
  static const String supportChat = '/support/chat';
  static const String emailUs = '/support/email';
}
