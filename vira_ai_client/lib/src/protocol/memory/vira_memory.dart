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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ViraMemory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerId;

  String content;

  String category;

  DateTime createdAt;

  /// Returns a shallow copy of this [ViraMemory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
