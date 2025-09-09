import 'package:hive_flutter/adapters.dart';
import 'package:new_app/core/models/article_model.dart';
import 'package:new_app/core/utils/App_constants.dart';

class LocalDatabaseHive {
  static void Init() {
    Hive.initFlutter();
    Hive.registerAdapter(ArticleAdapter());
    Hive.registerAdapter(SourceAdapter());
  }

  Future<void> SaveData<T>(String key, T value) async {
    final box = await Hive.openBox(AppConstants.LocaldatabaseBox);
    await box.put(key, value);
  }

  Future<T> GetData<T>(String key) async {
    final box = await Hive.openBox(AppConstants.LocaldatabaseBox);
    return box.get(key);
  }

  Future<void> DeleteData(String key) async {
    final box = await Hive.openBox(AppConstants.LocaldatabaseBox);
    await box.delete(key);
  }
}
