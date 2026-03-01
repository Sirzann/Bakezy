class OrderItemModel {
  final String productName;
  final int quantity;
  final double price;

  const OrderItemModel({
    required this.productName,
    required this.quantity,
    required this.price,
  });
}

class OrderModel {
  final String id;
  final String date;
  final List<OrderItemModel> items;
  final double total;
  final String status;

  const OrderModel({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
    required this.status,
  });
}
