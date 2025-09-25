import 'dart:math';
import 'package:faker/faker.dart';
enum PackageSize{
  S,
  M,
  L,
  XL
}



/// 策略模式
abstract interface class IShippingCostsImpl{
   String label();
   double calculate(Order order);
}

/// 自提
class PickUpInStore implements IShippingCostsImpl{
  @override
  String label() => 'Pick up in a store';

  @override
  double calculate(Order order) => 0.0;
}

/// 快递
class Expressage  implements IShippingCostsImpl{
  @override
  String label() => 'Expressage';

  @override
  double calculate(Order order){
    return order.items.fold(0.0, (sum, orderItem) => sum + _getOrderItemShippingPrice(orderItem));
  }


  double _getOrderItemShippingPrice(OrderItem orderItem) =>
      switch (orderItem.packageSize ?? PackageSize.S) {
        PackageSize.S => 1.99,
        PackageSize.M => 2.49,
        PackageSize.L => 2.99,
        PackageSize.XL => 3.49,
      };
}

/// 外卖
class Takeout  implements IShippingCostsImpl{
  @override
  String label() => 'Takeout';

  @override
  double calculate(Order order) => 100;
}

class Order {
  final List<OrderItem> items = [];

  double get price =>
      items.fold(0.0, (sum, orderItem) => sum + (orderItem.price ?? 0.0));

  void addOrderItem(OrderItem orderItem) => items.add(orderItem);
}


class OrderItem {
  OrderItem({
    this.title,
    this.price,
    this.packageSize,
  });

  String? title;
  double? price;
  PackageSize? packageSize;

  factory OrderItem.random() {
    const packageSizeList = PackageSize.values;
    final random = Random();
    return OrderItem(
      title: faker.lorem.word(),
      price: random.nextInt(100) - 0.01,
      packageSize: packageSizeList[random.nextInt(packageSizeList.length)],
    );
  }
}