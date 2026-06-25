import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const Map<String, String> _enValues = {
    'appName': 'Sila Fashion',
    'loading': 'Loading...',
    'error': 'Error',
    'success': 'Success',
    'cancel': 'Cancel',
    'confirm': 'Confirm',
    'ok': 'OK',
    'save': 'Save',
    'edit': 'Edit',
    'delete': 'Delete',
    'search': 'Search',
    'filter': 'Filter',
    'sort': 'Sort',
    'all': 'All',
    'viewAll': 'View All',
    'retry': 'Retry',
    'noData': 'No data available',
    'somethingWentWrong': 'Something went wrong',
    'login': 'Login',
    'register': 'Register',
    'logout': 'Logout',
    'email': 'Email',
    'password': 'Password',
    'confirmPassword': 'Confirm Password',
    'forgotPassword': 'Forgot Password?',
    'resetPassword': 'Reset Password',
    'sendResetLink': 'Send Reset Link',
    'fullName': 'Full Name',
    'phoneNumber': 'Phone Number',
    'dontHaveAccount': "Don't have an account?",
    'alreadyHaveAccount': 'Already have an account?',
    'signUp': 'Sign Up',
    'signIn': 'Sign In',
    'welcomeBack': 'Welcome Back',
    'createAccount': 'Create Account',
    'loginSubtitle': 'Sign in to continue shopping',
    'registerSubtitle': 'Create an account to start shopping',
    'back': 'Back',
    'home': 'Home',
    'featuredProducts': 'Featured Products',
    'newArrivals': 'New Arrivals',
    'bestSellers': 'Best Sellers',
    'flashSales': 'Flash Sales',
    'recommended': 'Recommended for You',
    'categories': 'Categories',
    'shopNow': 'Shop Now',
    'products': 'Products',
    'productDetails': 'Product Details',
    'addToCart': 'Add to Cart',
    'buyNow': 'Buy Now',
    'addToWishlist': 'Add to Wishlist',
    'description': 'Description',
    'reviews': 'Reviews',
    'selectSize': 'Select Size',
    'selectColor': 'Select Color',
    'inStock': 'In Stock',
    'outOfStock': 'Out of Stock',
    'quantity': 'Quantity',
    'similarProducts': 'Similar Products',
    'cart': 'Cart',
    'shoppingCart': 'Shopping Cart',
    'emptyCart': 'Your cart is empty',
    'subtotal': 'Subtotal',
    'shipping': 'Shipping',
    'freeShipping': 'Free Shipping',
    'tax': 'Tax',
    'total': 'Total',
    'applyCoupon': 'Apply Coupon',
    'checkout': 'Checkout',
    'orders': 'Orders',
    'orderHistory': 'Order History',
    'orderDetails': 'Order Details',
    'trackOrder': 'Track Order',
    'cancelOrder': 'Cancel Order',
    'reorder': 'Reorder',
    'profile': 'Profile',
    'myProfile': 'My Profile',
    'editProfile': 'Edit Profile',
    'changePassword': 'Change Password',
    'savedAddresses': 'Saved Addresses',
    'notificationSettings': 'Notification Settings',
    'languageSettings': 'Language Settings',
    'darkMode': 'Dark Mode',
    'searchProducts': 'Search Products',
    'recentSearches': 'Recent Searches',
    'trendingSearches': 'Trending Searches',
    'noResults': 'No results found',
    'wishlist': 'Wishlist',
    'emptyWishlist': 'Your wishlist is empty',
    'notifications': 'Notifications',
    'markAllRead': 'Mark all as read',
    'payment': 'Payment',
    'selectPaymentMethod': 'Select Payment Method',
    'paymentSuccessful': 'Payment Successful',
    'paymentFailed': 'Payment Failed',
    'cashOnDelivery': 'Cash on Delivery',
    'onboarding1Title': 'Discover Fashion',
    'onboarding1Subtitle': 'Explore the latest trends in fashion',
    'onboarding2Title': 'Shop Easily',
    'onboarding2Subtitle': 'Simple and secure checkout',
    'onboarding3Title': 'Fast Delivery',
    'onboarding3Subtitle': 'Get your orders delivered quickly',
    'getStarted': 'Get Started',
    'skip': 'Skip',
  };

  static const Map<String, String> _arValues = {
    'appName': 'صَلا فِيشِن',
    'loading': 'جاري التحميل...',
    'error': 'خطأ',
    'success': 'نجاح',
    'cancel': 'إلغاء',
    'confirm': 'تأكيد',
    'ok': 'موافق',
    'save': 'حفظ',
    'edit': 'تعديل',
    'delete': 'حذف',
    'search': 'بحث',
    'filter': 'تصفية',
    'sort': 'ترتيب',
    'all': 'الكل',
    'viewAll': 'عرض الكل',
    'retry': 'إعادة المحاولة',
    'noData': 'لا توجد بيانات',
    'somethingWentWrong': 'حدث خطأ ما',
    'login': 'تسجيل الدخول',
    'register': 'إنشاء حساب',
    'logout': 'تسجيل الخروج',
    'email': 'البريد الإلكتروني',
    'password': 'كلمة المرور',
    'confirmPassword': 'تأكيد كلمة المرور',
    'forgotPassword': 'نسيت كلمة المرور؟',
    'resetPassword': 'إعادة تعيين كلمة المرور',
    'sendResetLink': 'إرسال رابط إعادة التعيين',
    'fullName': 'الاسم الكامل',
    'phoneNumber': 'رقم الهاتف',
    'dontHaveAccount': 'ليس لديك حساب؟',
    'alreadyHaveAccount': 'لديك حساب بالفعل؟',
    'signUp': 'إنشاء حساب',
    'signIn': 'تسجيل الدخول',
    'welcomeBack': 'مرحباً بعودتك',
    'createAccount': 'إنشاء حساب',
    'loginSubtitle': 'سجّل الدخول للمتابعة في التسوق',
    'registerSubtitle': 'أنشئ حساباً للبدء في التسوق',
    'back': 'رجوع',
    'home': 'الرئيسية',
    'featuredProducts': 'منتجات مميزة',
    'newArrivals': 'وصل حديثاً',
    'bestSellers': 'الأكثر مبيعاً',
    'flashSales': 'عروض سريعة',
    'recommended': 'موصى لك',
    'categories': 'الفئات',
    'shopNow': 'تسوق الآن',
    'products': 'المنتجات',
    'productDetails': 'تفاصيل المنتج',
    'addToCart': 'أضف إلى السلة',
    'buyNow': 'اشتر الآن',
    'addToWishlist': 'أضف إلى المفضلة',
    'description': 'الوصف',
    'reviews': 'التقييمات',
    'selectSize': 'اختر المقاس',
    'selectColor': 'اختر اللون',
    'inStock': 'متوفر',
    'outOfStock': 'غير متوفر',
    'quantity': 'الكمية',
    'similarProducts': 'منتجات مشابهة',
    'cart': 'السلة',
    'shoppingCart': 'سلة التسوق',
    'emptyCart': 'سلتك فارغة',
    'subtotal': 'المجموع الفرعي',
    'shipping': 'الشحن',
    'freeShipping': 'شحن مجاني',
    'tax': 'الضريبة',
    'total': 'الإجمالي',
    'applyCoupon': 'تطبيق كوبون',
    'checkout': 'إتمام الشراء',
    'orders': 'الطلبات',
    'orderHistory': 'سجل الطلبات',
    'orderDetails': 'تفاصيل الطلب',
    'trackOrder': 'تتبع الطلب',
    'cancelOrder': 'إلغاء الطلب',
    'reorder': 'إعادة الطلب',
    'profile': 'الملف الشخصي',
    'myProfile': 'ملفي الشخصي',
    'editProfile': 'تعديل الملف الشخصي',
    'changePassword': 'تغيير كلمة المرور',
    'savedAddresses': 'العناوين المحفوظة',
    'notificationSettings': 'إعدادات الإشعارات',
    'languageSettings': 'إعدادات اللغة',
    'darkMode': 'الوضع الداكن',
    'searchProducts': 'بحث عن المنتجات',
    'recentSearches': 'عمليات البحث الأخيرة',
    'trendingSearches': 'عمليات البحث الرائجة',
    'noResults': 'لم يتم العثور على نتائج',
    'wishlist': 'المفضلة',
    'emptyWishlist': 'قائمة المفضلة فارغة',
    'notifications': 'الإشعارات',
    'markAllRead': 'تحديد الكل كمقروء',
    'payment': 'الدفع',
    'selectPaymentMethod': 'اختر طريقة الدفع',
    'paymentSuccessful': 'تم الدفع بنجاح',
    'paymentFailed': 'فشل الدفع',
    'cashOnDelivery': 'الدفع عند الاستلام',
    'onboarding1Title': 'اكتشف الموضة',
    'onboarding1Subtitle': 'استكشف أحدث صيحات الموضة',
    'onboarding2Title': 'تسوق بسهولة',
    'onboarding2Subtitle': 'إتمام شراء بسيط وآمن',
    'onboarding3Title': 'توصيل سريع',
    'onboarding3Subtitle': 'احصل على طلباتك بسرعة',
    'getStarted': 'ابدأ الآن',
    'skip': 'تخطي',
  };

  late final Map<String, String> _currentValues =
      locale.languageCode == 'ar' ? _arValues : _enValues;

  String translate(String key) {
    return _currentValues[key] ?? key;
  }

  String get appName => translate('appName');
  String get loading => translate('loading');
  String get error => translate('error');
  String get success => translate('success');
  String get cancel => translate('cancel');
  String get confirm => translate('confirm');
  String get ok => translate('ok');
  String get save => translate('save');
  String get edit => translate('edit');
  String get delete => translate('delete');
  String get search => translate('search');
  String get filter => translate('filter');
  String get sort => translate('sort');
  String get all => translate('all');
  String get viewAll => translate('viewAll');
  String get retry => translate('retry');
  String get noData => translate('noData');
  String get somethingWentWrong => translate('somethingWentWrong');
  String get login => translate('login');
  String get register => translate('register');
  String get logout => translate('logout');
  String get email => translate('email');
  String get password => translate('password');
  String get confirmPassword => translate('confirmPassword');
  String get forgotPassword => translate('forgotPassword');
  String get resetPassword => translate('resetPassword');
  String get sendResetLink => translate('sendResetLink');
  String get fullName => translate('fullName');
  String get phoneNumber => translate('phoneNumber');
  String get dontHaveAccount => translate('dontHaveAccount');
  String get alreadyHaveAccount => translate('alreadyHaveAccount');
  String get signUp => translate('signUp');
  String get signIn => translate('signIn');
  String get welcomeBack => translate('welcomeBack');
  String get createAccount => translate('createAccount');
  String get loginSubtitle => translate('loginSubtitle');
  String get registerSubtitle => translate('registerSubtitle');
  String get back => translate('back');
  String get home => translate('home');
  String get featuredProducts => translate('featuredProducts');
  String get newArrivals => translate('newArrivals');
  String get bestSellers => translate('bestSellers');
  String get flashSales => translate('flashSales');
  String get recommended => translate('recommended');
  String get categories => translate('categories');
  String get shopNow => translate('shopNow');
  String get products => translate('products');
  String get productDetails => translate('productDetails');
  String get addToCart => translate('addToCart');
  String get buyNow => translate('buyNow');
  String get addToWishlist => translate('addToWishlist');
  String get description => translate('description');
  String get reviews => translate('reviews');
  String get selectSize => translate('selectSize');
  String get selectColor => translate('selectColor');
  String get inStock => translate('inStock');
  String get outOfStock => translate('outOfStock');
  String get quantity => translate('quantity');
  String get similarProducts => translate('similarProducts');
  String get cart => translate('cart');
  String get shoppingCart => translate('shoppingCart');
  String get emptyCart => translate('emptyCart');
  String get subtotal => translate('subtotal');
  String get shipping => translate('shipping');
  String get freeShipping => translate('freeShipping');
  String get tax => translate('tax');
  String get total => translate('total');
  String get applyCoupon => translate('applyCoupon');
  String get checkout => translate('checkout');
  String get orders => translate('orders');
  String get orderHistory => translate('orderHistory');
  String get orderDetails => translate('orderDetails');
  String get trackOrder => translate('trackOrder');
  String get cancelOrder => translate('cancelOrder');
  String get reorder => translate('reorder');
  String get profile => translate('profile');
  String get myProfile => translate('myProfile');
  String get editProfile => translate('editProfile');
  String get changePassword => translate('changePassword');
  String get savedAddresses => translate('savedAddresses');
  String get notificationSettings => translate('notificationSettings');
  String get languageSettings => translate('languageSettings');
  String get darkMode => translate('darkMode');
  String get searchProducts => translate('searchProducts');
  String get recentSearches => translate('recentSearches');
  String get trendingSearches => translate('trendingSearches');
  String get noResults => translate('noResults');
  String get wishlist => translate('wishlist');
  String get emptyWishlist => translate('emptyWishlist');
  String get notifications => translate('notifications');
  String get markAllRead => translate('markAllRead');
  String get payment => translate('payment');
  String get selectPaymentMethod => translate('selectPaymentMethod');
  String get paymentSuccessful => translate('paymentSuccessful');
  String get paymentFailed => translate('paymentFailed');
  String get cashOnDelivery => translate('cashOnDelivery');
  String get onboarding1Title => translate('onboarding1Title');
  String get onboarding1Subtitle => translate('onboarding1Subtitle');
  String get onboarding2Title => translate('onboarding2Title');
  String get onboarding2Subtitle => translate('onboarding2Subtitle');
  String get onboarding3Title => translate('onboarding3Title');
  String get onboarding3Subtitle => translate('onboarding3Subtitle');
  String get getStarted => translate('getStarted');
  String get skip => translate('skip');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
