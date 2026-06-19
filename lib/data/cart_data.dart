import '../models/cart_item.dart';
import '../models/product.dart';

List<CartItem> cartItems = [];

void addToCart(Product product) {
  final existingItem = cartItems.firstWhere(
    (item) => item.product.id == product.id,
    orElse: () => CartItem(product: product),
  );

  if (cartItems.contains(existingItem)) {
    existingItem.quantity++;
  } else {
    cartItems.add(CartItem(product: product));
  }
}

void removeFromCart(int productId) {
  cartItems.removeWhere((item) => item.product.id == productId);
}

void updateQuantity(int productId, int quantity) {
  final item = cartItems.firstWhere(
    (item) => item.product.id == productId,
    orElse: () => CartItem(product: Product(id: 0, name: '', description: '', price: 0, image: '', category: '', storeId: 0)),
  );
  if (quantity > 0) {
    item.quantity = quantity;
  } else {
    removeFromCart(productId);
  }
}

double getTotalPrice() {
  return cartItems.fold(0, (sum, item) => sum + item.totalPrice);
}

int getTotalItems() {
  return cartItems.fold(0, (sum, item) => sum + item.quantity);
}

void clearCart() {
  cartItems.clear();
}
