class AppConstants {
  const AppConstants._();

  static const String appName = 'Tandem';
  static const String secureKeyPin = 'user_pin_hash';
  static const String secureKeyBiometricEnabled = 'biometric_enabled';

  static const int minWorkspaceMembers = 1;
  static const int maxWorkspaceMembers = 10;

  static const List<String> defaultCategories = [
    'Groceries',
    'Rent',
    'Fuel',
    'Travel',
    'Dining',
    'Subscriptions',
    'Utilities',
    'Entertainment',
    'Health',
    'Other',
  ];
}
