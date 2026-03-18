import 'package:get/get.dart';

/// Localization keys with type-safe access
/// Usage: Localization.forgotPassword.tr
class Localization {
  // App
  static String get appName => 'app_name'.tr;
  static String get welcome => 'welcome'.tr;
  
  // Authentication
  static String get login => 'login'.tr;
  static String get logout => 'logout'.tr;
  static String get email => 'email'.tr;
  static String get password => 'password'.tr;
  static String get forgotPassword => 'forgot_password'.tr;
  static String get signUp => 'sign_up'.tr;
  static String get dontHaveAccount => 'dont_have_account'.tr;
  static String get alreadyHaveAccount => 'already_have_account'.tr;
  
  // Common Actions
  static String get submit => 'submit'.tr;
  static String get cancel => 'cancel'.tr;
  static String get save => 'save'.tr;
  static String get delete => 'delete'.tr;
  static String get edit => 'edit'.tr;
  static String get search => 'search'.tr;
  static String get filter => 'filter'.tr;
  static String get sort => 'sort'.tr;
  static String get retry => 'retry'.tr;
  static String get ok => 'ok'.tr;
  static String get yes => 'yes'.tr;
  static String get no => 'no'.tr;
  
  // Status Messages
  static String get loading => 'loading'.tr;
  static String get error => 'error'.tr;
  static String get success => 'success'.tr;
  static String get warning => 'warning'.tr;
  static String get info => 'info'.tr;
  
  // Error Messages
  static String get noData => 'no_data'.tr;
  static String get noInternet => 'no_internet'.tr;
  static String get serverError => 'server_error'.tr;
  static String get unknownError => 'unknown_error'.tr;
  static String get validationError => 'validation_error'.tr;
  static String get unauthorized => 'unauthorized'.tr;
  static String get notFound => 'not_found'.tr;
  
  // Navigation
  static String get home => 'home'.tr;
  static String get profile => 'profile'.tr;
  static String get settings => 'settings'.tr;
  
  // Settings
  static String get language => 'language'.tr;
  static String get theme => 'theme'.tr;
  static String get darkMode => 'dark_mode'.tr;
  static String get lightMode => 'light_mode'.tr;
  static String get notifications => 'notifications'.tr;
  
  // About
  static String get about => 'about'.tr;
  static String get version => 'version'.tr;
  static String get contactUs => 'contact_us'.tr;
  static String get privacyPolicy => 'privacy_policy'.tr;
  static String get termsConditions => 'terms_conditions'.tr;
  
  // Coupon specific
  static String get coupons => 'coupons'.tr;
  static String get myCoupons => 'my_coupons'.tr;
  static String get availableCoupons => 'available_coupons'.tr;
  static String get usedCoupons => 'used_coupons'.tr;
  static String get expiredCoupons => 'expired_coupons'.tr;
  static String get couponCode => 'coupon_code'.tr;
  static String get discount => 'discount'.tr;
  static String get expiryDate => 'expiry_date'.tr;
  static String get redeemCoupon => 'redeem_coupon'.tr;
  static String get couponRedeemed => 'coupon_redeemed'.tr;
  static String get couponExpired => 'coupon_expired'.tr;
  static String get invalidCoupon => 'invalid_coupon'.tr;
  static String get viewDetails => 'view_details'.tr;
  static String get termsAndConditions => 'terms_and_conditions'.tr;
  
  // Validation Messages
  static String get emailRequired => 'email_required'.tr;
  static String get emailInvalid => 'email_invalid'.tr;
  static String get passwordRequired => 'password_required'.tr;
  static String get passwordTooShort => 'password_too_short'.tr;
  static String get passwordMismatch => 'password_mismatch'.tr;
  static String get fieldRequired => 'field_required'.tr;
}
