import '../models/order_model.dart';

final List<OrderModel> mockOrders = [
  OrderModel(
    id: '#2847',
    date: 'Today 10:32 AM',
    items: [
      OrderItemModel(productName: 'Sourdough', quantity: 1, price: 8.50),
      OrderItemModel(productName: 'Croissant', quantity: 2, price: 3.00),
    ],
    total: 14.50,
    status: 'Picked Up',
  ),
  OrderModel(
    id: '#2831',
    date: 'Feb 21 9:15 AM',
    items: [
      OrderItemModel(productName: 'Chocolat', quantity: 3, price: 3.00),
      OrderItemModel(productName: 'Ciabatta', quantity: 1, price: 3.00),
    ],
    total: 12.00,
    status: 'Picked Up',
  ),
  OrderModel(
    id: '#2809',
    date: 'Feb 18 11:00 AM',
    items: [
      OrderItemModel(productName: 'Choc Cake', quantity: 1, price: 44.50),
    ],
    total: 44.50,
    status: 'Picked Up',
  ),
  OrderModel(
    id: '#2794',
    date: 'Feb 15 8:45 AM',
    items: [
      OrderItemModel(productName: 'Tart', quantity: 1, price: 7.00),
      OrderItemModel(productName: 'Sourdough', quantity: 2, price: 4.25),
    ],
    total: 15.50,
    status: 'Picked Up',
  ),
];
