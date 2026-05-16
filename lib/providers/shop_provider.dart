import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class ShopProvider extends ChangeNotifier {
  final List<CartItemModel> _cartItems = [];
  final Set<String> _wishlistIds = {};
  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);
  Set<String> get wishlistIds => _wishlistIds;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<ProductModel> get allProducts => products;

  List<ProductModel> get featuredProducts =>
      products.where((product) => product.isFeatured).toList();

  List<ProductModel> get wishlistProducts =>
      products.where((product) => _wishlistIds.contains(product.id)).toList();

  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _cartItems.fold(0, (sum, item) => sum + item.total);

  double get shipping => _cartItems.isEmpty ? 0 : 250;

  double get total => subtotal + shipping;

  bool isInWishlist(String productId) => _wishlistIds.contains(productId);

  bool isInCart(String productId) =>
      _cartItems.any((item) => item.product.id == productId);

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.trim();
    notifyListeners();
  }

  List<ProductModel> filteredProducts({String? categoryOverride}) {
    final category = categoryOverride ?? _selectedCategory;
    return products.where((product) {
      final categoryMatch =
          category == 'All' || product.category == category;
      final query = _searchQuery.toLowerCase();
      final searchMatch = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query) ||
          product.subtitle.toLowerCase().contains(query);
      return categoryMatch && searchMatch;
    }).toList();
  }

  void toggleWishlist(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }

  void addToCart(ProductModel product, {String? size}) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size,
    );

    if (index >= 0) {
      _cartItems[index].quantity += 1;
    } else {
      _cartItems.add(CartItemModel(product: product, selectedSize: size));
    }
    notifyListeners();
  }

  void increaseQuantity(CartItemModel item) {
    item.quantity += 1;
    notifyListeners();
  }

  void decreaseQuantity(CartItemModel item) {
    if (item.quantity > 1) {
      item.quantity -= 1;
    } else {
      _cartItems.remove(item);
    }
    notifyListeners();
  }

  void removeFromCart(CartItemModel item) {
    _cartItems.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
