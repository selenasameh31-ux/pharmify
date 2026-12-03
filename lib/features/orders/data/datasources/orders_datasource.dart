import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/order.dart';

abstract class OrdersDataSource {
  bool get tracksSync;

  Stream<List<Order>> watchOrders(AppUser user);
  Future<void> saveOrder(Order o);
  Future<void> deleteOrder(String id);
}
