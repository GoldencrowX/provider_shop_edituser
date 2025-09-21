import 'package:flutter/material.dart';
import 'package:provider_shop_edituser/models/item.dart';

class ItemProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(
      id: 'i1',
      name: 'ปากกาสีน้ำเงิน',
      description: 'หมึกเจล เขียนลื่น',
      price: 25.0,
    ),
    Item(
      id: 'i2',
      name: 'สมุดบันทึกปกแข็ง',
      description: 'ขนาด A5, 120 แกรม',
      price: 89.0,
    ),
    Item(
      id: 'i3',
      name: 'คลิปหนีบกระดาษ',
      description: 'กล่องละ 50 ชิ้น, สีเงิน',
      price: 30.0,
    ),
  ];
  List<Item> get items => _items;
  Item findById(String id) {
    return _items.firstWhere((item) => item.id == id);
  }

  void updateItem(String id, Item newItem) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index] = newItem;
      notifyListeners(); // แจ้งเตือนการเปลี่ยนแปลง
    }
  }
}
