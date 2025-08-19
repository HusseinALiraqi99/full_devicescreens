import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_devicescreens/database/database_helper.dart';

class ItemsCubit extends Cubit<List<Map<String, dynamic>>> {
  final DatabaseHelper dbHelper = DatabaseHelper();
  String currentQuery = ''; // لتخزين نص البحث الحالي

  ItemsCubit() : super([]) {
    loadItems(); // تحميل العناصر عند إنشاء Cubit
  }

  // تحميل العناصر مع تطبيق فلتر البحث الحالي
  Future<void> loadItems() async {
    final items = await dbHelper.getItems();
    final filtered = items
        .where((item) => item['name'].toLowerCase().contains(currentQuery.toLowerCase()))
        .toList();
    filtered.sort((a, b) => a['name'].toLowerCase().compareTo(b['name'].toLowerCase()));
    emit(filtered); // إصدار الحالة المحدثة
  }

  // إضافة عنصر جديد
  Future<void> addItem(String name) async {
    await dbHelper.insertItem(name);
    loadItems(); // إعادة تحميل القائمة مع تطبيق البحث
  }

  // حذف عنصر
  Future<void> removeItem(int id) async {
    await dbHelper.deleteItem(id);
    loadItems(); // إعادة تحميل القائمة مع تطبيق البحث
  }

  // تعديل عنصر
  Future<void> updateItem(int id, String newName) async {
    await dbHelper.updateItem(id, newName);
    loadItems(); // إعادة تحميل القائمة مع تطبيق البحث
  }

  // البحث عن عناصر
  Future<void> searchItems(String query) async {
    currentQuery = query; // حفظ نص البحث الحالي
    loadItems(); // إعادة تحميل العناصر مع تطبيق الفلتر
  }
}
