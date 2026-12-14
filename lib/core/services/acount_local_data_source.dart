import 'package:http_task/core/services/data_base_service.dart';

class AccountLocalDataSource {
  AccountLocalDataSource(this._databaseService);

  final DatabaseService _databaseService;

  // Insert a new draft or update the existing one.
  Future<int> saveDraft({
    required String name,
    required String email,
    required String commercialName,
    required String commercialAccount,
    String? storeLicensePath,
  }) async {
    final db = await _databaseService.database;

    return db.transaction((txn) async {
      final now = DateTime.now().toIso8601String();

      final existingDraft = await txn.query(
        DatabaseService.pendingAccountsTable,
        columns: ['id'],
        limit: 1,
        orderBy: 'id ASC',
      );

      final data = <String, Object?>{
        'name': name.trim(),
        'email': email.trim(),
        'commercial_name': commercialName.trim(),
        'commercial_account': commercialAccount.trim(),
        'store_license_path': storeLicensePath,
        'is_synced': 0,
        'updated_at': now,
      };

      if (existingDraft.isNotEmpty) {
        final id = existingDraft.first['id'] as int;

        await txn.update(
          DatabaseService.pendingAccountsTable,
          data,
          where: 'id = ?',
          whereArgs: [id],
        );

        return id;
      }

      data['created_at'] = now;

      return txn.insert(DatabaseService.pendingAccountsTable, data);
    });
  }

  // Get the existing draft.
  Future<Map<String, Object?>?> getDraft() async {
    final db = await _databaseService.database;

    final result = await db.query(
      DatabaseService.pendingAccountsTable,
      limit: 1,
      orderBy: 'id ASC',
    );

    return result.isEmpty ? null : result.first;
  }

  // Check whether a draft exists.
  Future<bool> hasDraft() async {
    final db = await _databaseService.database;

    final result = await db.query(
      DatabaseService.pendingAccountsTable,
      columns: ['id'],
      limit: 1,
    );

    return result.isNotEmpty;
  }

  // Update a specific draft using its ID.
  Future<int> updateDraft({
    required int id,
    required String name,
    required String email,
    required String commercialName,
    required String commercialAccount,
    String? storeLicensePath,
  }) async {
    final db = await _databaseService.database;

    return db.update(
      DatabaseService.pendingAccountsTable,
      {
        'name': name.trim(),
        'email': email.trim(),
        'commercial_name': commercialName.trim(),
        'commercial_account': commercialAccount.trim(),
        'store_license_path': storeLicensePath,
        'is_synced': 0,
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete a specific draft.
  Future<void> deleteDraft(int id) async {
    final db = await _databaseService.database;

    await db.delete(
      DatabaseService.pendingAccountsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
