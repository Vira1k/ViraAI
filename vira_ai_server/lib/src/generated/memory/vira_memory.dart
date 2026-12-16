/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ViraMemory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ViraMemory._({
    this.id,
    required this.ownerId,
    required this.content,
    required this.category,
    required this.createdAt,
  });

  factory ViraMemory({
    int? id,
    required String ownerId,
    required String content,
    required String category,
    required DateTime createdAt,
  }) = _ViraMemoryImpl;

  factory ViraMemory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ViraMemory(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      content: jsonSerialization['content'] as String,
      category: jsonSerialization['category'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ViraMemoryTable();

  static const db = ViraMemoryRepository._();

  @override
  int? id;

  String ownerId;

  String content;

  String category;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ViraMemory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ViraMemory copyWith({
    int? id,
    String? ownerId,
    String? content,
    String? category,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ViraMemory',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'content': content,
      'category': category,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ViraMemory',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'content': content,
      'category': category,
      'createdAt': createdAt.toJson(),
    };
  }

  static ViraMemoryInclude include() {
    return ViraMemoryInclude._();
  }

  static ViraMemoryIncludeList includeList({
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    ViraMemoryInclude? include,
  }) {
    return ViraMemoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ViraMemoryImpl extends ViraMemory {
  _ViraMemoryImpl({
    int? id,
    required String ownerId,
    required String content,
    required String category,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         content: content,
         category: category,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ViraMemory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ViraMemory copyWith({
    Object? id = _Undefined,
    String? ownerId,
    String? content,
    String? category,
    DateTime? createdAt,
  }) {
    return ViraMemory(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ViraMemoryUpdateTable extends _is.UpdateTable<ViraMemoryTable> {
  ViraMemoryUpdateTable(super.table);

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ViraMemoryTable extends _is.Table<int?> {
  ViraMemoryTable({super.tableRelation}) : super(tableName: 'vira_memory') {
    updateTable = ViraMemoryUpdateTable(this);
    ownerId = _is.ColumnString(
      'ownerId',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ViraMemoryUpdateTable updateTable;

  late final _is.ColumnString ownerId;

  late final _is.ColumnString content;

  late final _is.ColumnString category;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    content,
    category,
    createdAt,
  ];
}

class ViraMemoryInclude extends _is.IncludeObject {
  ViraMemoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ViraMemory.t;
}

class ViraMemoryIncludeList extends _is.IncludeList {
  ViraMemoryIncludeList._({
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ViraMemory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ViraMemory.t;
}

class ViraMemoryRepository {
  const ViraMemoryRepository._();

  /// Returns a list of [ViraMemory]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ViraMemory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ViraMemory>(
      where: where?.call(ViraMemory.t),
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ViraMemory]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ViraMemory.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ViraMemory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ViraMemory>(
      where: where?.call(ViraMemory.t),
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ViraMemory] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ViraMemory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    int? offset,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ViraMemory>(
      where: where?.call(ViraMemory.t),
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ViraMemory] by its [id] or null if no such row exists.
  Future<ViraMemory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ViraMemory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ViraMemory]s in the list and returns the inserted rows.
  ///
  /// The returned [ViraMemory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> insert(
    _is.DatabaseSession session,
    List<ViraMemory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ViraMemory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ViraMemory] and returns the inserted row.
  ///
  /// The returned [ViraMemory] will have its `id` field set.
  Future<ViraMemory> insertRow(
    _is.DatabaseSession session,
    ViraMemory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ViraMemory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ViraMemory]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ViraMemory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> upsert(
    _is.DatabaseSession session,
    List<ViraMemory> rows, {
    required _is.ColumnSelections<ViraMemoryTable> conflictColumns,
    _is.ColumnSelections<ViraMemoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ViraMemoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ViraMemory>(
      rows,
      conflictColumns: conflictColumns(ViraMemory.t),
      updateColumns: updateColumns?.call(ViraMemory.t),
      updateWhere: updateWhere?.call(ViraMemory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ViraMemory] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ViraMemory] will have its `id` field set.
  Future<ViraMemory?> upsertRow(
    _is.DatabaseSession session,
    ViraMemory row, {
    required _is.ColumnSelections<ViraMemoryTable> conflictColumns,
    _is.ColumnSelections<ViraMemoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ViraMemoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ViraMemory>(
      row,
      conflictColumns: conflictColumns(ViraMemory.t),
      updateColumns: updateColumns?.call(ViraMemory.t),
      updateWhere: updateWhere?.call(ViraMemory.t),
      transaction: transaction,
    );
  }

  /// Updates all [ViraMemory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> update(
    _is.DatabaseSession session,
    List<ViraMemory> rows, {
    _is.ColumnSelections<ViraMemoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ViraMemory>(
      rows,
      columns: columns?.call(ViraMemory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ViraMemory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ViraMemory> updateRow(
    _is.DatabaseSession session,
    ViraMemory row, {
    _is.ColumnSelections<ViraMemoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ViraMemory>(
      row,
      columns: columns?.call(ViraMemory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ViraMemory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ViraMemory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ViraMemoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ViraMemory>(
      id,
      columnValues: columnValues(ViraMemory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ViraMemory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ViraMemoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ViraMemoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ViraMemory>(
      columnValues: columnValues(ViraMemory.t.updateTable),
      where: where(ViraMemory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ViraMemory]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> delete(
    _is.DatabaseSession session,
    List<ViraMemory> rows, {
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ViraMemory>(
      rows,
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ViraMemory].
  Future<ViraMemory> deleteRow(
    _is.DatabaseSession session,
    ViraMemory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ViraMemory>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ViraMemory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ViraMemoryTable> where,
    _is.OrderByBuilder<ViraMemoryTable>? orderBy,
    _is.OrderByListBuilder<ViraMemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ViraMemory>(
      where: where(ViraMemory.t),
      orderBy: orderBy?.call(ViraMemory.t),
      orderByList: orderByList?.call(ViraMemory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ViraMemoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ViraMemory>(
      where: where?.call(ViraMemory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ViraMemory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ViraMemoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ViraMemory>(
      where: where(ViraMemory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
