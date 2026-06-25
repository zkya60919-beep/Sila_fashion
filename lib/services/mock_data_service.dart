import 'package:uuid/uuid.dart';
import '../shared/models/product_model.dart';
import '../shared/models/category_model.dart';
import '../shared/models/order_model.dart';
import '../shared/models/cart_model.dart';
import '../shared/models/wishlist_model.dart';
import '../shared/models/user_model.dart';
import '../shared/models/notification_model.dart';

const _uuid = Uuid();

class MockDataService {
  static final MockDataService _instance = MockDataService._();
  static MockDataService get instance => _instance;
  MockDataService._();

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  final List<ProductModel> _products = _generateProducts();
  final List<CategoryModel> _categories = _generateCategories();
  final List<OrderModel> _orders = [];
  CartModel _cart = CartModel(
    id: 'cart_1',
    userId: 'user_1',
    items: [],
    subtotal: 0,
    createdAt: DateTime.now(),
  );
  WishlistModel _wishlist = WishlistModel(
    id: 'wish_1',
    userId: 'user_1',
    items: [],
    createdAt: DateTime.now(),
  );
  final List<NotificationModel> _notifications = _generateNotifications();
  final List<UserModel> _registeredUsers = [];

  static const adminEmail = 'ahmedzakimo7@gmail.com';
  static const adminPassword = '123456789';

  bool get isAdmin => _currentUser?.email == adminEmail;

  List<UserModel> get registeredUsers => List.unmodifiable(_registeredUsers);
  List<OrderModel> get allOrders => List.unmodifiable(_orders);
  double get totalRevenue => _orders.fold(0, (sum, o) => sum + o.total);

  UserModel login(String email, String password) {
    if (email == adminEmail && password == adminPassword) {
      _currentUser = UserModel(
        uid: 'admin_1',
        fullName: 'Ahmed Zakaria',
        email: email,
        isAdmin: true,
        createdAt: DateTime(2024, 1, 1),
        referralCode: 'ADMIN001',
      );
      return _currentUser!;
    }
    _currentUser = UserModel(
      uid: 'user_1',
      fullName: 'Sarah Ahmed',
      email: email,
      phoneNumber: '+20 100 123 4567',
      loyaltyPoints: 1250,
      customerLevel: 'Gold',
      referralCode: 'SILA1234',
      createdAt: DateTime.now(),
    );
    if (!_registeredUsers.any((u) => u.email == email)) {
      _registeredUsers.add(_currentUser!);
    }
    return _currentUser!;
  }

  UserModel register(String email, String password, String fullName) {
    _currentUser = UserModel(
      uid: _uuid.v4(),
      fullName: fullName,
      email: email,
      createdAt: DateTime.now(),
      referralCode: _uuid.v4().substring(0, 8).toUpperCase(),
    );
    _registeredUsers.add(_currentUser!);
    return _currentUser!;
  }

  void logout() {
    _currentUser = null;
  }

  void updateUser({String? fullName, String? phoneNumber, String? address}) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      fullName: fullName ?? _currentUser!.fullName,
      phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
      address: address ?? _currentUser!.address,
    );
    final idx = _registeredUsers.indexWhere((u) => u.uid == _currentUser!.uid);
    if (idx >= 0) {
      _registeredUsers[idx] = _currentUser!;
    }
  }

  bool get isLoggedIn => _currentUser != null;

  void restoreSession(String email) {
    if (email == adminEmail) {
      _currentUser = UserModel(
        uid: 'admin_1',
        fullName: 'Ahmed Zakaria',
        email: email,
        isAdmin: true,
        createdAt: DateTime(2024, 1, 1),
        referralCode: 'ADMIN001',
      );
    } else if (_registeredUsers.any((u) => u.email == email)) {
      _currentUser = _registeredUsers.firstWhere((u) => u.email == email);
    } else {
      _currentUser = UserModel(
        uid: email.hashCode.toString(),
        fullName: email.split('@').first,
        email: email,
        createdAt: DateTime.now(),
        referralCode: email.hashCode.toRadixString(16).substring(0, 8).toUpperCase(),
      );
    }
  }

  List<ProductModel> getProducts({String? category, bool? isFeatured, bool? isNewArrival, bool? isBestSeller, bool? isFlashSale, String? gender}) {
    var list = _products.where((p) => p.isActive).toList();
    if (category != null) list = list.where((p) => p.category == category).toList();
    if (gender != null) list = list.where((p) => p.tags.contains(gender)).toList();
    if (isFeatured == true) list = list.where((p) => p.isFeatured).toList();
    if (isNewArrival == true) list = list.where((p) => p.isNewArrival).toList();
    if (isBestSeller == true) list = list.where((p) => p.isBestSeller).toList();
    if (isFlashSale == true) list = list.where((p) => p.isFlashSale).toList();
    return list;
  }

  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  List<ProductModel> searchProducts(String query) {
    final q = query.toLowerCase();
    return _products.where((p) =>
        p.name.toLowerCase().contains(q) ||
        p.brand.toLowerCase().contains(q) ||
        p.category.toLowerCase().contains(q) ||
        p.description.toLowerCase().contains(q)).toList();
  }

  List<ProductModel> getSimilarProducts(String productId, String category) {
    return _products
        .where((p) => p.id != productId && p.category == category)
        .take(6)
        .toList();
  }

  List<CategoryModel> getCategories() => _categories;

  CartModel getCart() => _cart;

  void addToCart(CartItem item) {
    final items = List<CartItem>.from(_cart.items);
    final idx = items.indexWhere((i) =>
        i.productId == item.productId &&
        i.size == item.size &&
        i.color == item.color);
    if (idx >= 0) {
      items[idx] = items[idx].copyWith(quantity: items[idx].quantity + item.quantity);
    } else {
      items.add(item);
    }
    _cart = _cart.copyWith(items: items);
    _recalcCart();
  }

  void removeFromCart(int index) {
    final items = List<CartItem>.from(_cart.items);
    items.removeAt(index);
    _cart = _cart.copyWith(items: items);
    _recalcCart();
  }

  void updateCartQuantity(int index, int quantity) {
    final items = List<CartItem>.from(_cart.items);
    if (quantity <= 0) {
      items.removeAt(index);
    } else {
      items[index] = items[index].copyWith(quantity: quantity);
    }
    _cart = _cart.copyWith(items: items);
    _recalcCart();
  }

  void clearCart() {
    _cart = _cart.copyWith(items: []);
    _recalcCart();
  }

  void _recalcCart() {
    final subtotal = _cart.items.fold<double>(0, (sum, i) => sum + (i.price * i.quantity));
    final shippingFee = subtotal > 100 ? 0.0 : 10.0;
    final tax = subtotal * 0.1;
    final total = subtotal + shippingFee + tax - _cart.discount;
    _cart = _cart.copyWith(
      subtotal: subtotal,
      shippingFee: shippingFee,
      tax: tax,
      total: total,
    );
  }

  WishlistModel getWishlist() => _wishlist;

  void addToWishlist(WishlistItem item) {
    if (!_wishlist.items.any((i) => i.productId == item.productId)) {
      final items = List<WishlistItem>.from(_wishlist.items);
      items.add(item);
      _wishlist = _wishlist.copyWith(items: items);
    }
  }

  void removeFromWishlist(String productId) {
    final items = List<WishlistItem>.from(_wishlist.items);
    items.removeWhere((i) => i.productId == productId);
    _wishlist = _wishlist.copyWith(items: items);
  }

  bool isInWishlist(String productId) {
    return _wishlist.items.any((i) => i.productId == productId);
  }

  List<OrderModel> getOrders() => _orders;

  OrderModel createOrder({
    required String paymentMethod,
    required Address shippingAddress,
  }) {
    final order = OrderModel(
      id: _uuid.v4().substring(0, 8).toUpperCase(),
      userId: _currentUser?.uid ?? 'user_1',
      items: _cart.items
          .map((i) => OrderItem(
                productId: i.productId,
                productName: i.productName,
                productImage: i.productImage,
                price: i.price,
                quantity: i.quantity,
                size: i.size,
                color: i.color,
              ))
          .toList(),
      subtotal: _cart.subtotal,
      shippingFee: _cart.shippingFee,
      tax: _cart.tax,
      discount: _cart.discount,
      total: _cart.total,
      status: 'Pending',
      paymentMethod: paymentMethod,
      paymentStatus: paymentMethod == 'Cash On Delivery' ? 'Pending' : 'Paid',
      shippingAddress: shippingAddress,
      createdAt: DateTime.now(),
    );
    _orders.insert(0, order);
    clearCart();
    return order;
  }

  OrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }

  void addProduct(ProductModel product) {
    _products.add(product);
  }

  void removeProduct(String id) {
    _products.removeWhere((p) => p.id == id);
  }

  List<NotificationModel> getNotifications() => _notifications;

  void markNotificationRead(String id) {
    final idx = _notifications.indexWhere((n) => n.id == id);
    if (idx >= 0) _notifications[idx] = _notifications[idx].copyWith(isRead: true);
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
  }

  int get unreadCount => _notifications.where((n) => !n.isRead).length;
}

List<ProductModel> _generateProducts() {
  final now = DateTime.now();
  return [
    // ===== WATCHES (10) =====
    ProductModel(
      id: 'p1', name: 'Classic Gold Watch',
      description: 'ساعة كلاسيكية ذهبية أنيقة بتصميم عصري. علبة من الستانلس ستيل المذهب مع سوار جلدي فاخر. مثالية للإطلالات الرسمية واليومية.',
      brand: 'Sila Watches', category: 'Watches', price: 459.99, discountPrice: 389.99,
      stockQuantity: 25, rating: 4.8, reviewCount: 142, soldCount: 380,
      images: ['https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?w=400'],
      sizes: ['One Size'], colors: ['Gold', 'Silver', 'Rose Gold'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p2', name: 'Rose Gold Bracelet Watch',
      description: 'ساعة روز جولد أنثوية مع سوار من الجلد الناعم. مينا مرصع بأحجار كريستالية. إكسسوار أنيق لكل امرأة.',
      brand: 'Sila Watches', category: 'Watches', price: 329.99,
      stockQuantity: 35, rating: 4.7, reviewCount: 98, soldCount: 260,
      images: ['https://images.unsplash.com/photo-1542496658-e33a6d0d50f6?w=400', 'https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=400'],
      sizes: ['One Size'], colors: ['Rose Gold', 'Champagne', 'Silver'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p3', name: 'Elegant Silver Watch',
      description: 'ساعة فضية أنيقة بتصميم minimalist. حركة كوارتز سويسرية دقيقة. سوار من الستانلس ستيل المقاوم للصدأ.',
      brand: 'Sila Watches', category: 'Watches', price: 529.99,
      stockQuantity: 18, rating: 4.9, reviewCount: 67, soldCount: 180,
      images: ['https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=400', 'https://images.unsplash.com/photo-1542496658-e33a6d0d50f6?w=400'],
      sizes: ['One Size'], colors: ['Silver', 'White', 'Black'],
      isFeatured: true, isNewArrival: false, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p4', name: 'Leather Band Wrist Watch',
      description: 'ساعة جلدية فاخرة بتصميم كلاسيكي. سوار جلد أصلي مع مشبك ذهبي. مينا أبيض نقي مع عقارب ذهبية.',
      brand: 'Sila Watches', category: 'Watches', price: 289.99, discountPrice: 249.99,
      stockQuantity: 40, rating: 4.6, reviewCount: 210, soldCount: 520,
      images: ['https://images.unsplash.com/photo-1585123334904-845d60e97b29?w=400', 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400'],
      sizes: ['One Size'], colors: ['Brown', 'Black', 'Tan'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p5', name: 'Minimalist White Dial Watch',
      description: 'ساعة بموجب أبيض نقي بتصميم minimalist أنيق. سوار شبكي فضي ناعم. خفيفة ومريحة للارتداء اليومي.',
      brand: 'Sila Watches', category: 'Watches', price: 199.99,
      stockQuantity: 55, rating: 4.5, reviewCount: 178, soldCount: 450,
      images: ['https://images.unsplash.com/photo-1508057198894-247b23fe5ade?w=400', 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400'],
      sizes: ['One Size'], colors: ['White', 'Black', 'Navy'],
      isFeatured: true, isNewArrival: false, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p6', name: 'Pearl Crystal Watch',
      description: 'ساعة مرصعة باللؤلؤ والكريستال. تصميم أنثوي فاخر يناسب السهرات والمناسبات الخاصة. سوار ذهبي ناعم.',
      brand: 'Sila Watches', category: 'Watches', price: 689.99,
      stockQuantity: 10, rating: 4.9, reviewCount: 45, soldCount: 95,
      images: ['https://images.unsplash.com/photo-1508057198894-247b23fe5ade?w=400', 'https://images.unsplash.com/photo-1542496658-e33a6d0d50f6?w=400'],
      sizes: ['One Size'], colors: ['Pearl White', 'Champagne', 'Rose Gold'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p7', name: 'Two-Tone Stainless Watch',
      description: 'ساعة ثنائية اللون من الستانلس ستيل. مزيج من الذهب والفضة بتصميم أنيق. مقاومة للماء حتى 50 متر.',
      brand: 'Sila Watches', category: 'Watches', price: 389.99,
      stockQuantity: 22, rating: 4.7, reviewCount: 88, soldCount: 220,
      images: ['https://images.unsplash.com/photo-1523170335258-f5ed11844a49?w=400', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?w=400'],
      sizes: ['One Size'], colors: ['Gold/Silver', 'Rose Gold/Silver', 'All Silver'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p8', name: 'Chic Diamond Accent Watch',
      description: 'ساعة أنيقة بمرصعات من الألماس. تصميم فاخر مع ستانلس ستيل ذهبي. قطعة فنية تضفي لمسة من الفخامة.',
      brand: 'Sila Watches', category: 'Watches', price: 899.99, discountPrice: 749.99,
      stockQuantity: 8, rating: 5.0, reviewCount: 34, soldCount: 70,
      images: ['https://images.unsplash.com/photo-1585123334904-845d60e97b29?w=400', 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400'],
      sizes: ['One Size'], colors: ['Gold', 'Silver', 'Rose Gold'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p9', name: 'Sporty Chronograph Watch',
      description: 'ساعة كرونوغراف رياضية أنيقة. تصميم جريء مع 3 عدسات. سوار سيليكون مريح. مثالية للرياضة والحياة اليومية.',
      brand: 'Sila Watches', category: 'Watches', price: 259.99,
      stockQuantity: 45, rating: 4.4, reviewCount: 167, soldCount: 410,
      images: ['https://images.unsplash.com/photo-1508057198894-247b23fe5ade?w=400', 'https://images.unsplash.com/photo-1542496658-e33a6d0d50f6?w=400'],
      sizes: ['One Size'], colors: ['Black', 'Rose Gold', 'Silver'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p10', name: 'Vintage Roman Numeral Watch',
      description: 'ساعة فينتج بأرقام رومانية أنيقة. تصميم كلاسيكي عتيق. سوار جلد بني مع غرز يدوية. قطعة فريدة لمحبي الطراز القديم.',
      brand: 'Sila Watches', category: 'Watches', price: 349.99,
      stockQuantity: 15, rating: 4.8, reviewCount: 76, soldCount: 190,
      images: ['https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?w=400'],
      sizes: ['One Size'], colors: ['Brown', 'Black', 'Tan'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),

    // ===== GLASSES (10) =====
    ProductModel(
      id: 'p11', name: 'Cat Eye Sunglasses',
      description: 'نظارة شمسية عين القطة بتصميم جريء وأنيق. عدسات UV400 تحمي عينيك. إطارات سميكة تبرز أنوثة وجهك.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 189.99, discountPrice: 159.99,
      stockQuantity: 30, rating: 4.7, reviewCount: 134, soldCount: 340,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400'],
      sizes: ['One Size'], colors: ['Black', 'Tortoise', 'Red'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p12', name: 'Round Retro Glasses',
      description: 'نظارة رجعية دائرية بتصميم فينتج عصري. إطارات معدنية رفيعة. مثالية لإطلالة مستوحاة من التسعينات.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 149.99,
      stockQuantity: 40, rating: 4.5, reviewCount: 98, soldCount: 270,
      images: ['https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400'],
      sizes: ['One Size'], colors: ['Gold', 'Silver', 'Black'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p13', name: 'Aviator Sunglasses',
      description: 'نظارة طيار كلاسيكية بتصميم أيقوني. عدسات مستقطبة تقلل الوهج. إطار معدني متين مع وسادات أنف قابلة للتعديل.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 229.99,
      stockQuantity: 25, rating: 4.8, reviewCount: 187, soldCount: 460,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400'],
      sizes: ['One Size'], colors: ['Gold/Brown', 'Silver/Black', 'Black/Green'],
      isFeatured: true, isNewArrival: false, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p14', name: 'Heart Shaped Glasses',
      description: 'نظارة شمسية على شكل قلب رومانسية. إطارات وردية مع عدسات متدرجة. مثالية للمهرجانات والمناسبات الصيفية.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 119.99,
      stockQuantity: 50, rating: 4.4, reviewCount: 210, soldCount: 530,
      images: ['https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400'],
      sizes: ['One Size'], colors: ['Pink', 'Rose Gold', 'White'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p15', name: 'Oversized Square Sunglasses',
      description: 'نظارة شمسية مربعة كبيرة بتصميم جريء. تغطية واسعة للعين. إطارات سميكة عصرية. المفضلة لدى المشاهير.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 259.99,
      stockQuantity: 20, rating: 4.6, reviewCount: 78, soldCount: 200,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400'],
      sizes: ['One Size'], colors: ['Black', 'Tortoise', 'White'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p16', name: 'Blue Light Blocking Glasses',
      description: 'نظارة حماية من الضوء الأزرق. عدسات شفافة تمنع إجهاد العين الرقمي. مثالية للعمل على الحاسوب والهاتف.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 89.99,
      stockQuantity: 60, rating: 4.3, reviewCount: 245, soldCount: 610,
      images: ['https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400'],
      sizes: ['One Size'], colors: ['Clear', 'Black', 'Gold'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p17', name: 'Gradient Lens Sunglasses',
      description: 'نظارة شمسية بعدسات متدرجة أنيقة. لون يتدرج من الداكن للفاتح. إطار معدني خفيف الوزن. أنيقة وعملية.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 169.99,
      stockQuantity: 35, rating: 4.7, reviewCount: 112, soldCount: 290,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400'],
      sizes: ['One Size'], colors: ['Grey', 'Brown', 'Green'],
      isFeatured: true, isNewArrival: false, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p18', name: 'Rhinestone Embellished Glasses',
      description: 'نظارة شمسية مرصعة بالكريستال الفاخر. إطارات ذهبية مع أحجار راينستون لامعة. قطعة فنية لإطلالة ساحرة.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 449.99, discountPrice: 379.99,
      stockQuantity: 12, rating: 4.9, reviewCount: 56, soldCount: 130,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400'],
      sizes: ['One Size'], colors: ['Gold', 'Rose Gold', 'Silver'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p19', name: 'Sport Wrap Sunglasses',
      description: 'نظارة رياضية ملتفة بتصميم ديناميكي. عدسات مستقطبة مقاومة للكسر. إطار مرن يناسب جميع أنواع الوجوه.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 139.99,
      stockQuantity: 45, rating: 4.5, reviewCount: 145, soldCount: 370,
      images: ['https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400', 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400'],
      sizes: ['One Size'], colors: ['Black', 'Blue', 'Red'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p20', name: 'Vintage Round Metal Glasses',
      description: 'نظارة دائرية فينتج بإطار معدني رفيع. تصميم هاري بوتر الكلاسيكي. عدسات شفافة مع حماية UV. للقراءة والاستخدام اليومي.',
      brand: 'Sila Eyewear', category: 'Glasses', price: 109.99,
      stockQuantity: 55, rating: 4.6, reviewCount: 200, soldCount: 490,
      images: ['https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400', 'https://images.unsplash.com/photo-1508296695146-257a814070b4?w=400'],
      sizes: ['One Size'], colors: ['Gold', 'Silver', 'Black'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),

    // ===== PANTS (10) =====
    ProductModel(
      id: 'p21', name: 'High-Waist Skinny Jeans',
      description: 'جينز هاي ويست سكيني بقصة ضيقة. قماش دينم مرن ومريح. يحدد الخصر ويبرز القوام. أساسي في كل خزانة.',
      brand: 'Sila Denim', category: 'Pants', price: 169.99,
      stockQuantity: 50, rating: 4.6, reviewCount: 234, soldCount: 580,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Light Blue', 'Dark Blue', 'Black'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p22', name: 'Wide Leg Trousers',
      description: 'بنطلون واسع أنيق بقصة straight. قماش كريب ناعم عالي الجودة. مناسب للعمل والإطلالات الرسمية.',
      brand: 'Sila Pants', category: 'Pants', price: 199.99, discountPrice: 169.99,
      stockQuantity: 35, rating: 4.7, reviewCount: 123, soldCount: 310,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Black', 'Navy', 'Beige'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p23', name: 'Straight Leg Pants',
      description: 'بنطلون بقصة straight كلاسيكي. قماش قطني مريح مناسب لكل الفصول. تصميم بسيط وأنيق يناسب جميع الإطلالات.',
      brand: 'Sila Pants', category: 'Pants', price: 129.99,
      stockQuantity: 45, rating: 4.4, reviewCount: 156, soldCount: 390,
      images: ['https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Black', 'Grey', 'Khaki'],
      isFeatured: true, isNewArrival: false, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p24', name: 'Palazzo Pants Flowy',
      description: 'بنطلون بالاتسو واسع بقصة انسيابية. قماش شيفون خفيف وناعم. مثالي للإطلالات الصيفية والساحلية.',
      brand: 'Sila Pants', category: 'Pants', price: 159.99,
      stockQuantity: 40, rating: 4.8, reviewCount: 88, soldCount: 220,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['White', 'Sage', 'Dusty Rose'],
      isFeatured: false, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p25', name: 'Leather Leggings',
      description: 'لاقينز جلدي بتصميم عصري جريء. قماش جلدي ناعم مطاطي عالي الجودة. يضفي لمسة جريئة على أي إطلالة.',
      brand: 'Sila Pants', category: 'Pants', price: 249.99,
      stockQuantity: 25, rating: 4.5, reviewCount: 190, soldCount: 470,
      images: ['https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Black', 'Burgundy', 'Forest Green'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p26', name: 'Cargo Pants',
      description: 'بنطلون كارغو أنيق بجيوب عملية. قماش قطني متين. تصميم عصري مريح مثالي للخروجات اليومية والسفر.',
      brand: 'Sila Pants', category: 'Pants', price: 179.99,
      stockQuantity: 30, rating: 4.6, reviewCount: 112, soldCount: 280,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Olive', 'Black', 'Beige'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p27', name: 'Bootcut Denim Pants',
      description: 'بنطلون دينم بوت كت بقصة واسعة من الأسفل. قماش دينم كلاسيكي متين. مستوحى من موضة السبعينات.',
      brand: 'Sila Denim', category: 'Pants', price: 189.99,
      stockQuantity: 28, rating: 4.7, reviewCount: 78, soldCount: 200,
      images: ['https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Light Blue', 'Medium Blue', 'Black'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p28', name: 'Paper Bag Waist Pants',
      description: 'بنطلون وسط paper bag مع حزام خصر مطاطي. قماش كتان ناعم ومريح. تصميم أنيق يحدد الخصر ويبرز القوام.',
      brand: 'Sila Pants', category: 'Pants', price: 169.99,
      stockQuantity: 32, rating: 4.5, reviewCount: 143, soldCount: 360,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['White', 'Black', 'Camel'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p29', name: 'Casual Joggers',
      description: 'بنطلون جوجرز كاجوال مريح. قماش قطني ناعم مع أصفاد كاحل. جيوب جانبية وعملية. مثالي للاسترخاء والرياضة.',
      brand: 'Sila Pants', category: 'Pants', price: 99.99,
      stockQuantity: 65, rating: 4.3, reviewCount: 267, soldCount: 650,
      images: ['https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Grey', 'Black', 'Navy'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p30', name: 'Tailored Dress Pants',
      description: 'بنطلون رسمي أنيق بقصة tailored. قماش صوف مخلوط عالي الجودة. مثالي للاجتماعات والمقابلات العمل.',
      brand: 'Sila Pants', category: 'Pants', price: 299.99, discountPrice: 259.99,
      stockQuantity: 18, rating: 4.8, reviewCount: 67, soldCount: 160,
      images: ['https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Black', 'Navy', 'Charcoal'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),

    // ===== TOPS (10) =====
    ProductModel(
      id: 'p31', name: 'Basic Cotton T-Shirt',
      description: 'تيشيرت قطني أساسي بقصة مريحة. قماش 100% قطن مصري فاخر. مثالي للطبقات اليومية. متوفر بألوان متعددة.',
      brand: 'Sila Tops', category: 'Tops', price: 49.99,
      stockQuantity: 100, rating: 4.5, reviewCount: 312, soldCount: 780,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['White', 'Black', 'Grey', 'Navy'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p32', name: 'Silk Blouse',
      description: 'بلوزة حرير فاخرة بقصة أنيقة. قماش حرير طبيعي ناعم. تفاصيل أزرار أمامية مع ياقة V. مثالية للعمل والسهرات.',
      brand: 'Sila Tops', category: 'Tops', price: 199.99, discountPrice: 169.99,
      stockQuantity: 25, rating: 4.8, reviewCount: 89, soldCount: 230,
      images: ['https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400', 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Ivory', 'Blush', 'Lavender'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p33', name: 'Off Shoulder Top',
      description: 'توب أوف شولدر أنثوي بكشكشة ناعمة. قماش مطاطي ناعم يحدد القوام. مثالي للإطلالات الصيفية والمسائية.',
      brand: 'Sila Tops', category: 'Tops', price: 119.99,
      stockQuantity: 35, rating: 4.6, reviewCount: 145, soldCount: 360,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Red', 'Black', 'White'],
      isFeatured: true, isNewArrival: false, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p34', name: 'Cropped Knit Top',
      description: 'توب كروشيه قصير بقصة مريحة. قماش صوف ناعم دافئ. مثالي للطبقات مع الجاكيتات والبناطيل عالية الخصر.',
      brand: 'Sila Tops', category: 'Tops', price: 139.99,
      stockQuantity: 30, rating: 4.4, reviewCount: 178, soldCount: 440,
      images: ['https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400', 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Cream', 'Camel', 'Sage'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p35', name: 'Linen Button Up',
      description: 'بلوزة كتان بأزرار أمامية. قماش كتان طبيعي نقي. مناسبة للإطلالات الكاجوال والرسمية. باردة ومريحة في الصيف.',
      brand: 'Sila Tops', category: 'Tops', price: 159.99,
      stockQuantity: 40, rating: 4.7, reviewCount: 96, soldCount: 250,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['White', 'Blue Stripes', 'Pink'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p36', name: 'Wrap Top',
      description: 'توب ملفوف أنيق بحزام خصر. قماش جيرسي ناعم ومطاطي. يبرز القوام بشكل رائع. مناسب للعمل والمناسبات.',
      brand: 'Sila Tops', category: 'Tops', price: 109.99,
      stockQuantity: 35, rating: 4.5, reviewCount: 134, soldCount: 330,
      images: ['https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400', 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Burgundy', 'Black', 'Emerald'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p37', name: 'Lace Detail Top',
      description: 'توب بتفاصيل دانتيل رقيقة. أكمام شفافة مع تطريز دانتيل ناعم. تصميم رومانسي أنثوي مثالي للمواعيد والسهر.',
      brand: 'Sila Tops', category: 'Tops', price: 179.99,
      stockQuantity: 22, rating: 4.8, reviewCount: 67, soldCount: 170,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['White', 'Blush', 'Black'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p38', name: 'Oversized Hoodie',
      description: 'هودي أوفرسايز مريح وناعم. قماش قطني ثقيل مع بطانة فروية دافئة. جيب كنغري أمامي. مثالي للاسترخاء والكاجوال.',
      brand: 'Sila Tops', category: 'Tops', price: 149.99,
      stockQuantity: 55, rating: 4.6, reviewCount: 189, soldCount: 470,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Grey', 'Black', 'Blush'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: false,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p39', name: 'Sports Tank Top',
      description: 'توب رياضي مريح بقصة فضفاضة. قماش يمتص العرق وجاف سريعاً. مثالي للرياضة واليوغا والتمارين اليومية.',
      brand: 'Sila Tops', category: 'Tops', price: 69.99,
      stockQuantity: 70, rating: 4.3, reviewCount: 223, soldCount: 550,
      images: ['https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400', 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Black', 'White', 'Coral'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p40', name: 'Cashmere Sweater',
      description: 'كنزة كاشمير فاخرة بقصة كلاسيكية. صوف كاشمير منغولي نقي. ناعمة ودافئة بشكل لا يُصدق. قطعة استثمارية تدوم لسنوات.',
      brand: 'Sila Tops', category: 'Tops', price: 429.99, discountPrice: 369.99,
      stockQuantity: 15, rating: 4.9, reviewCount: 56, soldCount: 140,
      images: ['https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Camel', 'Grey', 'Burgundy', 'Navy'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true,       isActive: true,
      tags: ['women'],
      createdAt: now,
    ),

    // ===== DRESSES (10) =====
    ProductModel(
      id: 'p41', name: 'Floral Maxi Dress',
      description: 'فستان مكسي بطبعات زهور ربيعية. قماش شيفون خفيف ومنسدل. مثالي للحفلات والمناسبات الصيفية. يمنحك إطلالة أنثوية ساحرة.',
      brand: 'Sila Dresses', category: 'Dresses', price: 279.99, discountPrice: 239.99,
      stockQuantity: 30, rating: 4.7, reviewCount: 156, soldCount: 390,
      images: ['https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400', 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['Floral Blue', 'Floral Pink', 'Floral Yellow'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p42', name: 'Little Black Dress',
      description: 'فستان أسود قصير كلاسيكي. قطعة أساسية في كل خزانة. تصميم بسيط وأنيق يناسب جميع المناسبات. قماش مريح بقصة محددة للقوام.',
      brand: 'Sila Dresses', category: 'Dresses', price: 199.99,
      stockQuantity: 45, rating: 4.8, reviewCount: 234, soldCount: 580,
      images: ['https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400', 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Black', 'Navy'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p43', name: 'Bodycon Midi Dress',
      description: 'فستان ميدي بقصة bodycon أنيقة. قماش مطاطي يحدد القوام. مثالي للخروجات المسائية والعمل. تصميم يبرز أنوثتك.',
      brand: 'Sila Dresses', category: 'Dresses', price: 169.99,
      stockQuantity: 35, rating: 4.6, reviewCount: 189, soldCount: 470,
      images: ['https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400', 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Red', 'Black', 'Emerald'],
      isFeatured: true, isNewArrival: false, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p44', name: 'A-Line Mini Dress',
      description: 'فستان قصير بقصة A-line مرحة. قماش قطني ناعم مع حزام خصر. مثالي للإطلالات النهارية والكاجوال. مريح وأنيق.',
      brand: 'Sila Dresses', category: 'Dresses', price: 129.99,
      stockQuantity: 50, rating: 4.5, reviewCount: 178, soldCount: 440,
      images: ['https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400', 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['White', 'Black', 'Sky Blue'],
      isFeatured: false, isNewArrival: true, isBestSeller: false, isFlashSale: true, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p45', name: 'Lace Evening Gown',
      description: 'فستان سهرة طويل بالدانتيل الفاخر. أكمام شفافة مع تطريز دانتيل ناعم. ظهر مكشوف بتصميم جذاب. للمناسبات الكبرى.',
      brand: 'Sila Dresses', category: 'Dresses', price: 549.99, discountPrice: 469.99,
      stockQuantity: 12, rating: 4.9, reviewCount: 67, soldCount: 160,
      images: ['https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400', 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Black', 'Burgundy', 'Navy'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p46', name: 'Wrap Midi Dress',
      description: 'فستان ميدي ملفوف بحزام خصر. قماش جيرسي ناعم ومطاطي. يبرز القوام ويحدد الخصر. مثالي للعمل والمناسبات.',
      brand: 'Sila Dresses', category: 'Dresses', price: 189.99,
      stockQuantity: 28, rating: 4.7, reviewCount: 123, soldCount: 310,
      images: ['https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400', 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Dusty Rose', 'Sage', 'Black'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p47', name: 'Slip Silk Dress',
      description: 'فستان حريري ناعم بقصة slip. قماش حرير طبيعي فاخر. أحزمة رفيعة قابلة للتعديل. مثالي للسهرات الصيفية.',
      brand: 'Sila Dresses', category: 'Dresses', price: 329.99,
      stockQuantity: 20, rating: 4.8, reviewCount: 89, soldCount: 220,
      images: ['https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400', 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Champagne', 'Black', 'Slate'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p48', name: 'Shirt Dress',
      description: 'فستان بقصة قميص كلاسيكي. أزرار أمامية مع حزام خصر. قماش قطني مريح. مناسب للإطلالات النهارية والرسمية.',
      brand: 'Sila Dresses', category: 'Dresses', price: 159.99,
      stockQuantity: 40, rating: 4.5, reviewCount: 145, soldCount: 360,
      images: ['https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400', 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400'],
      sizes: ['XS', 'S', 'M', 'L', 'XL'], colors: ['White', 'Striped Blue', 'Olive'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p49', name: 'Tiered Ruffle Dress',
      description: 'فستان بطبقات كشكشة رومانسية. قماش شيفون خفيف ومتدفق. مثالي للمواعيد والمناسبات الرومانسية. أنثوي وجذاب.',
      brand: 'Sila Dresses', category: 'Dresses', price: 219.99,
      stockQuantity: 25, rating: 4.6, reviewCount: 112, soldCount: 280,
      images: ['https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400', 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Blush', 'Lavender', 'White'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p50', name: 'Sweater Knit Dress',
      description: 'فستان كنزة شتوي دافئ. قماش صوف ناعم مع ياقة عالية. فضفاض ومريح. مثالي لأيام الشتاء الباردة مع بوت طويل.',
      brand: 'Sila Dresses', category: 'Dresses', price: 259.99, discountPrice: 219.99,
      stockQuantity: 22, rating: 4.7, reviewCount: 98, soldCount: 250,
      images: ['https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400', 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=400'],
      sizes: ['XS', 'S', 'M', 'L'], colors: ['Camel', 'Grey', 'Burgundy'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true, isActive: true,
      tags: ['women'],
      createdAt: now,
    ),

    // ===== MEN (10) =====
    ProductModel(
      id: 'p51', name: 'Classic Oxford Shirt',
      description: 'قميص أوكسفورد كلاسيكي للرجال. قماش قطني عالي الجودة. أزرار أمامية مع ياقة صلبة. مثالي للعمل والإطلالات الرسمية.',
      brand: 'Sila Men', category: 'Men', price: 159.99,
      stockQuantity: 40, rating: 4.7, reviewCount: 189, soldCount: 470,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'], colors: ['White', 'Blue', 'Light Pink'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p52', name: 'Slim Fit Chinos',
      description: 'بنطلون شينو بقصة ضيقة للرجال. قماش قطني مريح. مثالي للعمل والكاجوال. متوفر بألوان عصرية متعددة.',
      brand: 'Sila Men', category: 'Men', price: 139.99,
      stockQuantity: 50, rating: 4.6, reviewCount: 234, soldCount: 580,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Khaki', 'Navy', 'Olive'],
      isFeatured: true, isNewArrival: true, isBestSeller: true, isFlashSale: true, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p53', name: 'Leather Bomber Jacket',
      description: 'جاكيت بومبر جلدي للرجال. جلد طبيعي فاخر مع بطانة دافئة. سحاب أمامي مع جيوب جانبية. قطعة أيقونية لكل رجل.',
      brand: 'Sila Men', category: 'Men', price: 499.99, discountPrice: 429.99,
      stockQuantity: 18, rating: 4.8, reviewCount: 78, soldCount: 190,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Black', 'Brown'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p54', name: 'Graphic T-Shirt',
      description: 'تيشيرت رجالي بطبعة جرافيك عصرية. قماش 100% قطن مصري ناعم. مثالي للإطلالات الكاجوال اليومية.',
      brand: 'Sila Men', category: 'Men', price: 49.99,
      stockQuantity: 80, rating: 4.4, reviewCount: 312, soldCount: 780,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'], colors: ['Black', 'White', 'Navy'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p55', name: 'Tailored Suit Jacket',
      description: 'جاكيت بدلة رسمي بقصة tailored. قماش صوف إيطالي فاخر. مثالي للمقابلات والمناسبات الرسمية. أناقة لا تضاهى.',
      brand: 'Sila Men', category: 'Men', price: 699.99,
      stockQuantity: 12, rating: 4.9, reviewCount: 56, soldCount: 140,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Charcoal', 'Navy', 'Black'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p56', name: 'Denim Jacket',
      description: 'جاكيت دينم كلاسيكي للرجال. قماش دينم متين مع أزرار نحاسية. تصميم خالد يناسب جميع الإطلالات.',
      brand: 'Sila Men', category: 'Men', price: 229.99,
      stockQuantity: 30, rating: 4.7, reviewCount: 167, soldCount: 420,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Light Blue', 'Dark Blue'],
      isFeatured: true, isNewArrival: false, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p57', name: 'Casual Hoodie',
      description: 'هودي رجالي كاجوال ناعم. قماش قطني ثقيل مع جيب كنغري. مثالي للاسترخاء والرياضة والكاجوال.',
      brand: 'Sila Men', category: 'Men', price: 109.99,
      stockQuantity: 55, rating: 4.5, reviewCount: 245, soldCount: 610,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'], colors: ['Grey', 'Black', 'Burgundy'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: true, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p58', name: 'Cargo Shorts',
      description: 'شورت كارغو عملي للرجال. جيوب متعددة. قماش قطني متين. مثالي للصيف والسفر والأنشطة الخارجية.',
      brand: 'Sila Men', category: 'Men', price: 79.99,
      stockQuantity: 60, rating: 4.3, reviewCount: 198, soldCount: 490,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Beige', 'Olive', 'Black'],
      isFeatured: false, isNewArrival: false, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p59', name: 'Merino Wool Sweater',
      description: 'كنزة صوف ميرينو فاخرة للرجال. صوف طبيعي ناعم لا يسبب الحكة. مثالية للشتاء وللطبقات. أناقة دافئة.',
      brand: 'Sila Men', category: 'Men', price: 299.99, discountPrice: 259.99,
      stockQuantity: 20, rating: 4.8, reviewCount: 89, soldCount: 220,
      images: ['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400', 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400'],
      sizes: ['S', 'M', 'L', 'XL'], colors: ['Camel', 'Grey', 'Navy'],
      isFeatured: true, isNewArrival: true, isBestSeller: false, isFlashSale: true, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
    ProductModel(
      id: 'p60', name: 'Jogger Sweatpants',
      description: 'بنطلون جوجرز رجالي رياضي. قماش قطني ناعم مع أصفاد كاحل. جيوب عملية. مثالي للرياضة والاسترخاء.',
      brand: 'Sila Men', category: 'Men', price: 89.99,
      stockQuantity: 65, rating: 4.4, reviewCount: 267, soldCount: 650,
      images: ['https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400', 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400'],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'], colors: ['Grey', 'Black', 'Navy'],
      isFeatured: false, isNewArrival: true, isBestSeller: true, isFlashSale: false, isActive: true,
      tags: ['men'],
      createdAt: now,
    ),
  ];
}

List<CategoryModel> _generateCategories() {
  return const [
    CategoryModel(id: 'c1', name: 'Watches', nameAr: 'ساعات', description: 'Elegant watches for every occasion', image: '', productCount: 10),
    CategoryModel(id: 'c2', name: 'Glasses', nameAr: 'نظارات', description: 'Stylish eyewear collection', image: '', productCount: 10),
    CategoryModel(id: 'c3', name: 'Pants', nameAr: 'بناطيل', description: 'Comfortable and chic pants', image: '', productCount: 10),
    CategoryModel(id: 'c4', name: 'Tops', nameAr: 'توب', description: 'Fashion tops and blouses', image: '', productCount: 10),
    CategoryModel(id: 'c5', name: 'Dresses', nameAr: 'فساتين', description: 'Beautiful dresses for every occasion', image: '', productCount: 10),
    CategoryModel(id: 'c6', name: 'Men', nameAr: 'رجالي', description: 'Men\'s fashion collection', image: '', productCount: 10),
  ];
}

List<NotificationModel> _generateNotifications() {
  final now = DateTime.now();
  return [
    NotificationModel(id: 'n1', title: 'Summer Sale!', body: 'Get up to 50% off on summer collection', type: 'offer', createdAt: now.subtract(const Duration(hours: 2))),
    NotificationModel(id: 'n2', title: 'Order Shipped', body: 'Your order has been shipped', type: 'order', createdAt: now.subtract(const Duration(hours: 6))),
    NotificationModel(id: 'n3', title: 'New Arrivals', body: 'Check out our new spring collection', type: 'general', createdAt: now.subtract(const Duration(days: 1))),
    NotificationModel(id: 'n4', title: 'Flash Sale', body: '48 hours flash sale - Up to 70% off!', type: 'offer', isRead: true, createdAt: now.subtract(const Duration(days: 2))),
    NotificationModel(id: 'n5', title: 'Delivery Update', body: 'Your package will be delivered tomorrow', type: 'delivery', isRead: true, createdAt: now.subtract(const Duration(days: 3))),
  ];
}
