import 'package:flutter/material.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/main_navigation_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/explore/explore_screen.dart';
import '../screens/explore/search_results_screen.dart';
import '../screens/trips/trip_details_screen.dart';
import '../screens/booking/seat_selection_screen.dart';
import '../screens/booking/passenger_info_screen.dart';
import '../screens/booking/payment_screen.dart';
import '../screens/booking/booking_confirmation_screen.dart';
import '../screens/tickets/digital_ticket_screen.dart';
import '../screens/bookings/my_bookings_screen.dart';
import '../screens/bookings/booking_details_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/static_pages.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/admin_trips_screen.dart';
import '../screens/admin/admin_bookings_screen.dart';
import '../screens/admin/admin_users_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String mainNavigation = '/main';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String searchResults = '/search-results';
  static const String tripDetails = '/trip-details';
  static const String seatSelection = '/seat-selection';
  static const String passengerInfo = '/passenger-info';
  static const String payment = '/payment';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String digitalTicket = '/digital-ticket';
  static const String myBookings = '/my-bookings';
  static const String bookingDetails = '/booking-details';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String helpSupport = '/help-support';
  static const String termsConditions = '/terms-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String adminDashboard = '/admin';
  static const String adminTrips = '/admin/trips';
  static const String adminBookings = '/admin/bookings';
  static const String adminUsers = '/admin/users';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        login: (context) => const LoginScreen(),
        register: (context) => const RegisterScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        mainNavigation: (context) => const MainNavigationScreen(),
        home: (context) => HomeScreen(onNavigateToExplore: () {}),
        explore: (context) => const ExploreScreen(),
        searchResults: (context) => const SearchResultsScreen(),
        tripDetails: (context) => const TripDetailsScreen(),
        seatSelection: (context) => const SeatSelectionScreen(),
        passengerInfo: (context) => const PassengerInfoScreen(),
        payment: (context) => const PaymentScreen(),
        bookingConfirmation: (context) => const BookingConfirmationScreen(),
        digitalTicket: (context) => const DigitalTicketScreen(),
        myBookings: (context) => const MyBookingsScreen(),
        bookingDetails: (context) => const BookingDetailsScreen(),
        notifications: (context) => const NotificationsScreen(),
        profile: (context) => const ProfileScreen(),
        editProfile: (context) => const EditProfileScreen(),
        helpSupport: (context) => const HelpSupportScreen(),
        termsConditions: (context) => const TermsConditionsScreen(),
        privacyPolicy: (context) => const PrivacyPolicyScreen(),
        adminDashboard: (context) => const AdminDashboardScreen(),
        adminTrips: (context) => const AdminTripsScreen(),
        adminBookings: (context) => const AdminBookingsScreen(),
        adminUsers: (context) => const AdminUsersScreen(),
      };
}
