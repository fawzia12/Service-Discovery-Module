import 'home_service.dart';
import 'service_package.dart';

/// Item added to the in-memory Chill Ghar booking cart.
class CartItem {
  const CartItem({
    required this.service,
    required this.package,
    this.quantity = 1,
  });

  final HomeService service;
  final ServicePackage package;
  final int quantity;

  int get lineTotal => package.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      service: service,
      package: package,
      quantity: quantity ?? this.quantity,
    );
  }
}
