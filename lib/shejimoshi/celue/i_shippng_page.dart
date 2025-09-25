
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../main.dart';
import 'base_model.dart';

class StrategyExample extends StatefulWidget {
  const StrategyExample();

  @override
  _StrategyExampleState createState() => _StrategyExampleState();
}

class _StrategyExampleState extends State<StrategyExample> {
  final List<IShippingCostsImpl> _shippingCostsStrategyList = [
    PickUpInStore(),
    Expressage(),
    Takeout(),
  ];

  Order _order = Order();

  late IShippingCostsImpl inSelect;

  @override
  void initState() {
    super.initState();
    inSelect = _shippingCostsStrategyList[0];
  }

  void createdOrder(){
    try {
      final orderItem = OrderItem.random();
      print(orderItem);
      setState(() {
        _order.addOrderItem(orderItem);
      });
    } catch (e) {
      print(e);
    }
  }

  void clearOrder(){
    setState(() {
      _order = Order();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Theme.of(context).canvasColor,
        child: Padding(
          padding: EdgeInsets.only(top: KPadding),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  orderButton(
                      onPressed:createdOrder,
                      icon: Icons.add,
                      text: 'Add'
                  ),
                  SizedBox(width: KPadding),
                  orderButton(
                      onPressed: clearOrder,
                      icon: Icons.clear,
                      text: 'Clear'
                  ),
                ],
              ),
              Expanded(child: ListView.builder(
                itemCount: _order.items.length,
                itemBuilder: (context, index){
                  return orderItemWidget(_order.items[index]);
                },
              ),)
            ],
          ),
        ),
      ),
      floatingActionButton:PopupMenuButton<IShippingCostsImpl>(
          initialValue: _shippingCostsStrategyList[0],
          itemBuilder: (context) {
            // 子项构造函数
            return <PopupMenuEntry<IShippingCostsImpl>>[
              PopupMenuItem(value: _shippingCostsStrategyList[0], child: const Text('取货')),
              PopupMenuItem(value: _shippingCostsStrategyList[1], child: const Text('快递')),
              PopupMenuItem(value: _shippingCostsStrategyList[2], child: const Text('外卖')),
            ];
          },
          onSelected: (value){
            setState(() {
              inSelect = value;
            });
          },
      ),
      bottomNavigationBar: _order.items.isNotEmpty ? Card(
        color: Theme.of(context).canvasColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('订单摘要'),
            ListTile(
              title: Text('商品价格'),
              trailing: Text(_order.price.toString()),
            ),
            ListTile(
              title: Text('配送费用'),
              trailing: Text(inSelect.calculate(_order).toString()),
            ),
            ListTile(
              title: Text('实际支付金额'),
              trailing: Text((_order.price + inSelect.calculate(_order)).toString()),
            ),
          ],
        )
      ) :  SizedBox(),
    );
  }

  Widget orderButton({
    VoidCallback? onPressed,
    required IconData icon,
    required String text,
  }){
    return GestureDetector(
      onTap: onPressed,
      child: Row(
        children: [
          Text(text),
          Icon(icon),
        ],
      ),
    );
  }

  Widget orderItemWidget(OrderItem orderItem){
    return ListTile(
      title: Text(orderItem.title ?? ''),
      subtitle: Text('${orderItem.price ?? 0.0}'),
      trailing: Text(orderItem.packageSize?.name ?? ''),
    );
  }

}


