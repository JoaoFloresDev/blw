// Local outbox for everything the suggestion box sends (votes and text). João 09/12/2026 on
// b32: the user never sees a send failure ("só faz uma animação e agradece"). Every item is
// written here first; the UI thanks right away. Then: send now → if it failed, ONE retry
// after 5 s → if it still failed, again on every next app open / resume until it goes
// through. The idempotency key is the payload's `suggestion_id`: an item is queued once,
// removed only after the server stored it (or refused it for good), and two flushes never
// run at once, so a text is never sent twice by this client.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Result of one POST: stored (200), refused for good (4xx except 429: never retried), or
/// failed (network, timeout, 5xx, 429: retried later).
enum OutboxSendResult { stored, refused, failed }

typedef OutboxSender = Future<OutboxSendResult> Function(Map<String, dynamic> item);

class SuggestionOutbox {
  SuggestionOutbox({
    OutboxSender? sender,
    this.retryDelay = const Duration(seconds: 5),
    String Function()? endpoint,
  })  : _sender = sender ?? _httpSend,
        _endpoint = endpoint ?? (() => defaultEndpoint);

  // MARK: - Constants

  /// Same key as the poll's old vote queue, so votes queued by b31/b32 still go out.
  static const String storageKey = 'gck.poll.pending';
  static const int maxItems = 30;
  static const String defaultEndpoint = 'https://gambitstudiotech.com/api/suggest.php';

  /// DEBUG builds only: `flutter.debug.suggest_endpoint` in the app's defaults points sends at
  /// another host (an unreachable one to force the failure path). Release builds ignore it.
  static const String debugEndpointKey = 'debug.suggest_endpoint';

  // MARK: - Properties

  final OutboxSender _sender;
  final Duration retryDelay;
  final String Function() _endpoint;
  SharedPreferences? _prefs;
  bool _isFlushing = false;
  Timer? _retryTimer;

  /// Analytics hook (taxonomy §2.10 action triple): suggestion_delivery_started (queued),
  /// _completed (stored), _failed + error_code (`network` = kept for a retry, `http_<status>` =
  /// refused for good and dropped — the case that hid the chunked-body bug of b32).
  void Function(String name, Map<String, Object> params)? onEvent;

  // MARK: - Queue

  Future<SharedPreferences> _store() async => _prefs ??= await SharedPreferences.getInstance();

  @visibleForTesting
  Future<List<Map<String, dynamic>>> items() async {
    final raw = (await _store()).getStringList(storageKey) ?? const <String>[];
    final out = <Map<String, dynamic>>[];
    for (final s in raw) {
      try {
        out.add(Map<String, dynamic>.from(jsonDecode(s) as Map));
      } catch (_) {
        // A corrupt line is dropped, never retried forever.
      }
    }
    return out;
  }

  Future<void> _save(List<Map<String, dynamic>> list) async {
    final prefs = await _store();
    final keep = list.length > maxItems ? list.sublist(list.length - maxItems) : list;
    if (keep.isEmpty) {
      await prefs.remove(storageKey);
    } else {
      await prefs.setStringList(storageKey, keep.map(jsonEncode).toList());
    }
  }

  static String? idOf(Map<String, dynamic> item) {
    final payload = item['payload'];
    if (payload is Map) return payload['suggestion_id'] as String?;
    return null;
  }

  /// Queues [payload] (it must carry `suggestion_id`) and starts sending in the background.
  /// Returns at once: the caller thanks the user whatever happens next.
  Future<void> enqueue({required String bundleId, required Map<String, Object> payload}) async {
    final list = await items();
    final id = payload['suggestion_id'];
    if (list.any((i) => idOf(i) == id)) return;
    await _save([...list, {'bundle_id': bundleId, 'payload': payload}]);
    onEvent?.call('suggestion_delivery_started', {'kind': '${payload['kind'] ?? 'suggestion'}'});
    unawaited(_sendNowThenRetryOnce());
  }

  Future<void> _sendNowThenRetryOnce() async {
    final left = await flush();
    if (left == 0) return;
    _retryTimer?.cancel();
    _retryTimer = Timer(retryDelay, () => unawaited(flush()));
  }

  /// Sends every queued item in order; stops at the first failure (kept for the next open).
  /// Returns how many items are still queued.
  Future<int> flush() async {
    if (_isFlushing) return (await items()).length;
    _isFlushing = true;
    try {
      var list = await items();
      while (list.isNotEmpty) {
        final item = list.first;
        final result = await _sender({...item, 'endpoint': _endpoint()});
        final kind = '${(item['payload'] as Map)['kind'] ?? 'suggestion'}';
        if (result == OutboxSendResult.failed) {
          onEvent?.call('suggestion_delivery_failed', {'kind': kind, 'error_code': 'network'});
          break;
        }
        if (result == OutboxSendResult.stored) {
          onEvent?.call('suggestion_delivery_completed', {'kind': kind});
        } else {
          onEvent?.call('suggestion_delivery_failed', {'kind': kind, 'error_code': 'http_${lastRefusedStatus ?? 0}'});
        }
        // Re-read: an enqueue may have landed while this send was in flight.
        list = (await items()).where((i) => idOf(i) != idOf(item)).toList();
        await _save(list);
      }
      return list.length;
    } finally {
      _isFlushing = false;
    }
  }

  @visibleForTesting
  void cancelRetry() => _retryTimer?.cancel();

  // MARK: - HTTP

  /// HTTP status of the last refusal (for the analytics error_code).
  static int? lastRefusedStatus;

  static Future<OutboxSendResult> _httpSend(Map<String, dynamic> item) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
    try {
      final request = await client.postUrl(Uri.parse(item['endpoint'] as String));
      request.headers.contentType = ContentType.json;
      request.headers.set('Accept', 'application/json');
      request.headers.set('X-Gambit-App', item['bundle_id'] as String);
      // An explicit Content-Length: without it dart:io sends the body chunked and the host's
      // PHP reads an empty php://input → 400 "json" (why João's b32 send never arrived).
      final body = utf8.encode(jsonEncode(item['payload']));
      request.contentLength = body.length;
      request.add(body);
      final response = await request.close().timeout(const Duration(seconds: 20));
      await response.drain<void>();
      final status = response.statusCode;
      if (status == 200) return OutboxSendResult.stored;
      if (status >= 400 && status < 500 && status != 429) {
        lastRefusedStatus = status;
        return OutboxSendResult.refused;
      }
      return OutboxSendResult.failed;
    } catch (_) {
      return OutboxSendResult.failed;
    } finally {
      client.close(force: true);
    }
  }
}
