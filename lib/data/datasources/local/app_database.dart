import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('FavoriteCoin')
class FavoriteCoins extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get symbol => text()();
  RealColumn get price => real()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [FavoriteCoins])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<FavoriteCoin>> getAllFavorites() => select(favoriteCoins).get();

  Future<void> addFavorite(FavoriteCoin coin) =>
      into(favoriteCoins).insertOnConflictUpdate(coin);

  Future<void> removeFavorite(String id) =>
      (delete(favoriteCoins)..where((tbl) => tbl.id.equals(id))).go();

  Future<bool> isFavorite(String id) async {
    final query =
        await (select(favoriteCoins)..where((tbl) => tbl.id.equals(id))).get();
    return query.isNotEmpty;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'cryptodash.db'));
    return NativeDatabase(file);
  });
}
