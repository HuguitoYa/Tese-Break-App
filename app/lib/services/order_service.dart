
import 'package:flutter/material.dart';
import '../models/order_model.dart';
import 'cart_service.dart';

class OrderService extends ChangeNotifier {
  OrderService._internal();

  static final OrderService instance = OrderService._internal();

  final List<OrderModel> _orders = [];

  List<OrderModel> get orders {
    return List.unmodifiable(_orders);
  }

  int get orderCount => _orders.length;

  OrderModel createOrder({
    required DateTime pickupDateTime,
  }) {
    final cart = CartService.instance;

    if (cart.isEmpty) {
      throw Exception('No puedes realizar un pedido con el carrito vacío.');
    }

    final now = DateTime.now();
    final orderId = now.microsecondsSinceEpoch.toString();

    final orderNumber =
        'TB-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${orderId.substring(orderId.length - 6)}';

    final order = OrderModel(
      id: orderId,
      orderNumber: orderNumber,
      items: cart.items.map((item) => item.copyWith()).toList(),
      createdAt: now,
      pickupDateTime: pickupDateTime,
      status: 'Pendiente',
    );

    _orders.insert(0, order);

    cart.clearCart();

    notifyListeners();

    return order;
  }

  OrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere(
        (order) => order.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  void updateOrderStatus({
    required String orderId,
    required String newStatus,
  }) {
    if (!OrderModel.availableStatuses.contains(newStatus)) {
      throw ArgumentError('El estado del pedido no es válido.');
    }

    final index = _orders.indexWhere(
      (order) => order.id == orderId,
    );

    if (index == -1) return;

    _orders[index] = _orders[index].copyWith(
      status: newStatus,
    );

    notifyListeners();
  }

  void cancelOrder(String orderId) {
    final order = getOrderById(orderId);

    if (order == null) return;

    if (order.status != 'Pendiente') return;

    updateOrderStatus(
      orderId: orderId,
      newStatus: 'Cancelado',
    );
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }
}
