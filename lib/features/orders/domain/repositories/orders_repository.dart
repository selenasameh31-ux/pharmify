import '../../../auth/domain/entities/app_user.dart';
import '../entities/order.dart';

abstract class OrdersRepository {
  bool get tracksSync;

  Stream<List<Order>> watchOrders(AppUser user);
  Future<void> saveOrder(Order o);
  Future<void> deleteOrder(String id);
}
