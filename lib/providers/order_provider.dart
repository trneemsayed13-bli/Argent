import 'package:flutter/foundation.dart';
import '../data/repositories/order_repository.dart';
import '../data/models/order_entity.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository repository;
  List<OrderEntity> _orders = [];
  bool _isLoading = false;
  String _error = '';

  OrderProvider(this.repository);

  List<OrderEntity> get orders => _orders;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadOrders() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _orders = await repository.getAllOrders();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> placeOrder(OrderEntity order) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final id = await repository.placeOrder(order);
      await loadOrders();
      _isLoading = false;
      notifyListeners();
      return id > 0;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> updateOrderStatus(int id, String status) async {
    try {
      await repository.updateOrderStatus(id, status);
      await loadOrders();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}