class AppConstants {
  static const String appName = 'Sila Fashion';
  static const String appNameArabic = 'صَلا فِيشِن';
  static const String appTagline = 'Elevate Your Style';
  static const String appVersion = '1.0.0';

  // API
  static const String baseUrl = 'https://api.silafashion.com';
  static const int apiTimeout = 30000;
  static const int maxRetries = 3;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache
  static const Duration cacheDuration = Duration(hours: 1);
  static const Duration longCacheDuration = Duration(days: 7);

  // Animation
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String localeKey = 'locale';
  static const String themeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding_completed';
  static const String cartIdKey = 'cart_id';

  // Collections (Firestore)
  static const String usersCollection = 'users';
  static const String productsCollection = 'products';
  static const String categoriesCollection = 'categories';
  static const String ordersCollection = 'orders';
  static const String cartCollection = 'cart';
  static const String wishlistCollection = 'wishlist';
  static const String addressesCollection = 'addresses';
  static const String reviewsCollection = 'reviews';
  static const String couponsCollection = 'coupons';
  static const String notificationsCollection = 'notifications';
  static const String analyticsCollection = 'analytics';
  static const String paymentsCollection = 'payments';
  static const String referralsCollection = 'referrals';
  static const String rewardPointsCollection = 'reward_points';
  static const String settingsCollection = 'settings';

  // Regex
  static const String emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^[0-9]{11}$';
  static const String nameRegex = r'^[a-zA-Z\s]{2,50}$';

  // Images
  static const String defaultProfileImage = 'assets/images/default_profile.png';
  static const String placeholderImage = 'assets/images/placeholder.png';
  static const String logoImage = 'assets/images/logo.png';
  static const String splashImage = 'assets/images/splash.png';

  // Categories
  static const List<String> defaultCategories = [
    'Men',
    'Women',
    'Kids',
    'Shoes',
    'Accessories',
    'New Collection',
  ];

  // Order Statuses
  static const List<String> orderStatuses = [
    'Pending',
    'Confirmed',
    'Processing',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];

  // Payment Methods
  static const List<String> paymentMethods = [
    'Paymob',
    'Visa',
    'Mastercard',
    'Vodafone Cash',
    'InstaPay',
    'Cash On Delivery',
  ];
}
