import '../dao/item_dao.dart';
import '../models/silver_item.dart';

class ItemRepository {
  final ItemDao itemDao;

  ItemRepository(this.itemDao);

  Future<List<SilverItem>> getAllItems() async {
    return await itemDao.getAllItems();
  }

  Future<int> addItem(SilverItem item) async {
    return await itemDao.insertItem(item);
  }

  Future<int> updateItem(SilverItem item) async {
    return await itemDao.updateItem(item);
  }

  Future<int> deleteItem(int id) async {
    return await itemDao.deleteItem(id);
  }

  Future<SilverItem?> getItemById(int id) async {
    return await itemDao.getItemById(id);
  }

  Future<List<SilverItem>> searchItems(String query) async {
    return await itemDao.searchItems(query);
  }

  Future<List<SilverItem>> getItemsByCategory(String category) async {
    return await itemDao.getItemsByCategory(category);
  }
}