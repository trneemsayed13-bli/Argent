import '../dao/order_dao.dart';
import '../models/order_entity.dart';

class OrderRepository {
  final OrderDao orderDao;

  OrderRepository(this.orderDao);

  Future<List<OrderEntity>> getAllOrders() async {
    return await orderDao.getAllOrders();
  }

  Future<int> placeOrder(OrderEntity order) async {
    return await orderDao.insertOrder(order);
  }

  Future<int> updateOrderStatus(int id, String status) async {
    return await orderDao.updateOrderStatus(id, status);
  }

  Future<int> deleteOrder(int id) async {
    return await orderDao.deleteOrder(id);
  }

  Future<OrderEntity?> getOrderById(int id) async {
    return await orderDao.getOrderById(id);
  }
}