import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class MemoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ViraMemory> saveMemory(
    Session session,
    String content,
    String category,
  ) async {
    final ownerId = session.authenticated!.userIdentifier;

    final memory = ViraMemory(
      ownerId: ownerId,
      content: content,
      category: category,
      createdAt: DateTime.now().toUtc(),
    );

    return await ViraMemory.db.insertRow(session, memory);
  }

  Future<List<ViraMemory>> getMemories(
    Session session,
  ) async {
    final ownerId = session.authenticated!.userIdentifier;

    return await ViraMemory.db.find(
      session,
      where: (t) => t.ownerId.equals(ownerId),
      orderBy: (t) => t.createdAt,
      
    );
  }

  Future<bool> deleteMemory(
    Session session,
    int id,
  ) async {
    final ownerId = session.authenticated!.userIdentifier;

    final memory = await ViraMemory.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(id) & t.ownerId.equals(ownerId),
    );

    if (memory == null) return false;

    await ViraMemory.db.deleteRow(session, memory);
    return true;
  }
}

