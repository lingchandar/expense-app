import 'package:uuid/uuid.dart';

class IdGenerator {
  const IdGenerator._();

  static const _uuid = Uuid();

  static String recordId() => _uuid.v4();

  static String workspaceId() => 'ws_${_uuid.v4().substring(0, 8)}';

  static String invitationCode() {
    final raw = _uuid.v4().replaceAll('-', '').substring(0, 6).toUpperCase();
    return 'TANDEM-$raw';
  }
}
