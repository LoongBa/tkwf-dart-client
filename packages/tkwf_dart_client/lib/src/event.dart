import 'dart:convert';

/// A single domain event carried on the RPC response side-channel (ADR33).
class RpcEventData {
  const RpcEventData({
    required this.name,
    required this.type,
    required this.data,
    required this.timestamp,
    this.triggeredBy,
    this.correlationId,
  });

  final String name;
  final String type;
  final Object? data;
  final String? triggeredBy;
  final String timestamp;
  final String? correlationId;

  Map<String, dynamic> toJson() => {
        'name': name,
        'type': type,
        'data': data,
        if (triggeredBy != null) 'triggeredBy': triggeredBy,
        'timestamp': timestamp,
        if (correlationId != null) 'correlationId': correlationId,
      };
}

/// Tolerant envelope parser: malformed entries are skipped individually.
///
/// Accepts an already-decoded object or a JSON string; returns `[]` on
/// malformed input.
List<RpcEventData> parseRpcEventEnvelope(Object? raw) {
  Object? env = raw;
  if (raw is String) {
    try {
      env = jsonDecode(raw);
    } catch (_) {
      return const [];
    }
  }
  if (env is! Map) return const [];
  final events = env['events'];
  if (events is! List) return const [];
  final out = <RpcEventData>[];
  for (final item in events) {
    if (item is! Map) continue;
    final name = item['name'];
    final type = item['type'];
    final timestamp = item['timestamp'];
    if (name is! String || type is! String || timestamp is! String) continue;
    out.add(RpcEventData(
      name: name,
      type: type,
      data: item['data'] ?? const <String, dynamic>{},
      triggeredBy:
          item['triggeredBy'] is String ? item['triggeredBy'] as String : null,
      timestamp: timestamp,
      correlationId: item['correlationId'] is String
          ? item['correlationId'] as String
          : null,
    ));
  }
  return out;
}

/// Base64Url(UTF-8 JSON) decoder. Throws [FormatException] on invalid input;
/// callers (REST side-channel) decide how to degrade.
String base64UrlDecode(String str) {
  final b64 = str.replaceAll('-', '+').replaceAll('_', '/');
  final padded = b64 + '=' * ((4 - (b64.length % 4)) % 4);
  final bytes = base64Decode(padded);
  return utf8.decode(bytes);
}

/// Process-local event bus for RPC-carried events (best-effort side-channel).
class TkwfEventBus {
  final Map<String, Set<void Function(RpcEventData)>> _handlers = {};

  /// Registers [handler]; returns an unsubscribe function.
  void Function() on(String eventName, void Function(RpcEventData) handler) {
    final set =
        _handlers.putIfAbsent(eventName, () => <void Function(RpcEventData)>{});
    set.add(handler);
    return () => off(eventName, handler);
  }

  void off(String eventName, void Function(RpcEventData) handler) {
    final set = _handlers[eventName];
    if (set == null) return;
    set.remove(handler);
    if (set.isEmpty) _handlers.remove(eventName);
  }

  /// Dispatches by [RpcEventData.name]; handler exceptions are isolated.
  void emit(RpcEventData event) {
    if (event.name.isEmpty) return;
    final set = _handlers[event.name];
    if (set == null) return;
    for (final handler in List.of(set)) {
      try {
        handler(event);
      } catch (_) {
        // Best-effort side-channel: never propagate handler failures.
      }
    }
  }

  void dispatch(List<RpcEventData> envelope) {
    if (envelope.isEmpty) return;
    for (final event in envelope) {
      emit(event);
    }
  }

  void clear() => _handlers.clear();

  bool get isEmpty => _handlers.isEmpty;
}
