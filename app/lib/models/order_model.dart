
import 'cart_item.dart';

class OrderModel {
  final String id;
  final String orderNumber;
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime pickupDateTime;
  final String status;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required List<CartItem> items,
    required this.createdAt,
    required this.pickupDateTime,
    this.status = 'Pendiente',
  }) : items = List.unmodifiable(
          items.map((item) => item.copyWith()),
        );

  double get total {
    return items.fold(
      0.0,
      (sum, item) => sum + item.total,
    );
  }

  int get itemCount {
    return items.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  static const List<String> availableStatuses = [
    'Pendiente',
    'Preparando',
    'Listo para recoger',
    'Entregado',
    'Cancelado',
  ];

  OrderModel copyWith({
    String? id,
    String? orderNumber,
    List<CartItem>? items,
    DateTime? createdAt,
    DateTime? pickupDateTime,
    String? status,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      pickupDateTime: pickupDateTime ?? this.pickupDateTime,
      status: status ?? this.status,
    );
  }
}
