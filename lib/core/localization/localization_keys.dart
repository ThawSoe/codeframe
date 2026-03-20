import 'package:code_frame/core/localization/languages/en_us.dart';

/// Localization keys with type-safe access
/// Usage: Localization.forgotPassword
class Localization {
  static final Map<String, String> _currentLanguage = enUS;

  // App
  static String get appName =>
      _currentLanguage['app_name'] ?? 'Customer Coupon';
  static String get welcome => _currentLanguage['welcome'] ?? 'Welcome';

  // Authentication
  static String get login => _currentLanguage['login'] ?? 'Login';
  static String get logout => _currentLanguage['logout'] ?? 'Logout';
  static String get email => _currentLanguage['email'] ?? 'Email';
  static String get password => _currentLanguage['password'] ?? 'Password';
  static String get forgotPassword =>
      _currentLanguage['forgot_password'] ?? 'Forgot Password?';
  static String get signUp => _currentLanguage['sign_up'] ?? 'Sign Up';
  static String get dontHaveAccount =>
      _currentLanguage['dont_have_account'] ?? "Don't have an account?";
  static String get alreadyHaveAccount =>
      _currentLanguage['already_have_account'] ?? 'Already have an account?';

  // Common Actions
  static String get submit => _currentLanguage['submit'] ?? 'Submit';
  static String get cancel => _currentLanguage['cancel'] ?? 'Cancel';
  static String get save => _currentLanguage['save'] ?? 'Save';
  static String get delete => _currentLanguage['delete'] ?? 'Delete';
  static String get edit => _currentLanguage['edit'] ?? 'Edit';
  static String get search => _currentLanguage['search'] ?? 'Search';
  static String get filter => _currentLanguage['filter'] ?? 'Filter';
  static String get sort => _currentLanguage['sort'] ?? 'Sort';
  static String get retry => _currentLanguage['retry'] ?? 'Retry';
  static String get ok => _currentLanguage['ok'] ?? 'OK';
  static String get yes => _currentLanguage['yes'] ?? 'Yes';
  static String get no => _currentLanguage['no'] ?? 'No';

  // Status Messages
  static String get loading => _currentLanguage['loading'] ?? 'Loading...';
  static String get error => _currentLanguage['error'] ?? 'Error';
  static String get success => _currentLanguage['success'] ?? 'Success';
  static String get warning => _currentLanguage['warning'] ?? 'Warning';
  static String get info => _currentLanguage['info'] ?? 'Info';

  // Error Messages
  static String get noData =>
      _currentLanguage['no_data'] ?? 'No data available';
  static String get noInternet =>
      _currentLanguage['no_internet'] ?? 'No internet connection';
  static String get serverError =>
      _currentLanguage['server_error'] ?? 'Server error occurred';
  static String get unknownError =>
      _currentLanguage['unknown_error'] ?? 'Unknown error occurred';
  static String get validationError =>
      _currentLanguage['validation_error'] ?? 'Validation error';
  static String get unauthorized =>
      _currentLanguage['unauthorized'] ?? 'Unauthorized access';
  static String get notFound => _currentLanguage['not_found'] ?? 'Not found';

  // Navigation
  static String get home => _currentLanguage['home'] ?? 'Home';
  static String get profile => _currentLanguage['profile'] ?? 'Profile';
  static String get settings => _currentLanguage['settings'] ?? 'Settings';

  // Settings
  static String get language => _currentLanguage['language'] ?? 'Language';
  static String get theme => _currentLanguage['theme'] ?? 'Theme';
  static String get darkMode => _currentLanguage['dark_mode'] ?? 'Dark Mode';
  static String get lightMode => _currentLanguage['light_mode'] ?? 'Light Mode';
  static String get notifications =>
      _currentLanguage['notifications'] ?? 'Notifications';

  // About
  static String get about => _currentLanguage['about'] ?? 'About';
  static String get version => _currentLanguage['version'] ?? 'Version';
  static String get contactUs => _currentLanguage['contact_us'] ?? 'Contact Us';
  static String get privacyPolicy =>
      _currentLanguage['privacy_policy'] ?? 'Privacy Policy';
  static String get termsConditions =>
      _currentLanguage['terms_conditions'] ?? 'Terms & Conditions';

  // Coupon specific
  static String get coupons => _currentLanguage['coupons'] ?? 'Coupons';
  static String get myCoupons => _currentLanguage['my_coupons'] ?? 'My Coupons';
  static String get availableCoupons =>
      _currentLanguage['available_coupons'] ?? 'Available Coupons';
  static String get usedCoupons =>
      _currentLanguage['used_coupons'] ?? 'Used Coupons';
  static String get expiredCoupons =>
      _currentLanguage['expired_coupons'] ?? 'Expired Coupons';
  static String get couponCode =>
      _currentLanguage['coupon_code'] ?? 'Coupon Code';
  static String get discount => _currentLanguage['discount'] ?? 'Discount';
  static String get expiryDate =>
      _currentLanguage['expiry_date'] ?? 'Expiry Date';
  static String get redeemCoupon =>
      _currentLanguage['redeem_coupon'] ?? 'Redeem Coupon';
  static String get couponRedeemed =>
      _currentLanguage['coupon_redeemed'] ?? 'Coupon Redeemed Successfully';
  static String get couponExpired =>
      _currentLanguage['coupon_expired'] ?? 'This coupon has expired';
  static String get invalidCoupon =>
      _currentLanguage['invalid_coupon'] ?? 'Invalid coupon code';
  static String get viewDetails =>
      _currentLanguage['view_details'] ?? 'View Details';
  static String get termsAndConditions =>
      _currentLanguage['terms_and_conditions'] ?? 'Terms and Conditions';

  // Validation Messages
  static String get emailRequired =>
      _currentLanguage['email_required'] ?? 'Email is required';
  static String get emailInvalid =>
      _currentLanguage['email_invalid'] ?? 'Please enter a valid email';
  static String get passwordRequired =>
      _currentLanguage['password_required'] ?? 'Password is required';
  static String get passwordTooShort =>
      _currentLanguage['password_too_short'] ??
      'Password must be at least 6 characters';
  static String get passwordMismatch =>
      _currentLanguage['password_mismatch'] ?? 'Passwords do not match';
  static String get fieldRequired =>
      _currentLanguage['field_required'] ?? 'This field is required';
}
