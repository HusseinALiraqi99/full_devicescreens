import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_devicescreens/database/database_helper.dart';

class ItemsCubit extends Cubit<List<Map<String, dynamic>>> {
  final DatabaseHelper dbHelper = DatabaseHelper();

  ItemsCubit() : super([]) {
    loadItems();
  }

  void loadItems() async {
    final items = await dbHelper.getItems();
    items.sort((a, b) => a['name'].toLowerCase().compareTo(b['name'].toLowerCase()));
    emit(items);
  }

  void addItem(String name) async {
    await dbHelper.insertItem(name);
    loadItems();
  }

  void removeItem(int id) async {
    await dbHelper.deleteItem(id);
    loadItems();
  }

  void updateItem(int id, String newName) async {
    await dbHelper.updateItem(id, newName);
    loadItems();
  }

  void searchItems(String query) async {
    final items = await dbHelper.getItems();
    final filtered = items
        .where((item) => item['name'].toLowerCase().contains(query.toLowerCase()))
        .toList();
    filtered.sort((a, b) => a['name'].toLowerCase().compareTo(b['name'].toLowerCase()));
    emit(filtered);
  }
}
