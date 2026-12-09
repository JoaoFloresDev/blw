// SuggestionOutbox (João 09/12/2026 on b32): a send failure is never shown; the text waits in
// a local outbox, is retried once after 5 s and then on the next opens, and reaches the
// server exactly once (idempotency key = suggestion_id).

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:blw/feature_poll/suggestion_outbox.dart';

/// Scripted server: answers in order, records every POST.
class _FakeServer {
  _FakeServer(this.answers);

  final List<OutboxSendResult> answers;
  final List<Map<String, dynamic>> posts = [];
  final List<String> stored = [];

  Future<OutboxSendResult> send(Map<String, dynamic> item) async {
    posts.add(item);
    final result = posts.length <= answers.length ? answers[posts.length - 1] : OutboxSendResult.stored;
    if (result == OutboxSendResult.stored) stored.add((item['payload'] as Map)['suggestion_id'] as String);
    return result;
  }
}

Map<String, Object> _payload(String id) => {'suggestion_id': id, 'app': 'blw', 'text': '[teste] mais receitas'};

Future<void> _settle([int ms = 30]) => Future<void>.delayed(Duration(milliseconds: ms));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the automatic retry waits 5 seconds by default', () {
    expect(SuggestionOutbox().retryDelay, const Duration(seconds: 5));
  });

  test('fail → retry after the delay fails → next open succeeds → stored once', () async {
    final server = _FakeServer([OutboxSendResult.failed, OutboxSendResult.failed, OutboxSendResult.stored]);
    final outbox = SuggestionOutbox(sender: server.send, retryDelay: const Duration(milliseconds: 60));

    await outbox.enqueue(bundleId: 'com.bemestar.POC', payload: _payload('aaaa-1'));
    await _settle();
    expect(server.posts.length, 1, reason: 'sent right away');
    expect((await outbox.items()).length, 1, reason: 'kept after the failure');

    await _settle(120);
    expect(server.posts.length, 2, reason: 'one automatic retry after the delay');
    expect((await outbox.items()).length, 1, reason: 'still kept: the next open retries');

    // Next open: a new outbox over the same storage (the app was closed).
    final nextOpen = SuggestionOutbox(sender: server.send, retryDelay: const Duration(milliseconds: 60));
    expect(await nextOpen.flush(), 0);
    expect(server.posts.length, 3);
    expect(server.stored, ['aaaa-1'], reason: 'reached the server exactly once');
    expect(await nextOpen.items(), isEmpty);

    // Later opens send nothing again.
    await nextOpen.flush();
    await _settle(120);
    expect(server.posts.length, 3);
  });

  test('the same suggestion_id is queued once', () async {
    final server = _FakeServer([OutboxSendResult.failed, OutboxSendResult.failed]);
    final outbox = SuggestionOutbox(sender: server.send, retryDelay: const Duration(seconds: 30));
    await outbox.enqueue(bundleId: 'b', payload: _payload('dup-1'));
    await _settle();
    await outbox.enqueue(bundleId: 'b', payload: _payload('dup-1'));
    await _settle();
    expect((await outbox.items()).length, 1);
    outbox.cancelRetry();
  });

  test('two flushes at once send each item once', () async {
    final server = _FakeServer([]);
    final outbox = SuggestionOutbox(sender: server.send);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(SuggestionOutbox.storageKey, [
      '{"bundle_id":"b","payload":{"suggestion_id":"x-1"}}',
      '{"bundle_id":"b","payload":{"suggestion_id":"x-2"}}',
    ]);
    await Future.wait([outbox.flush(), outbox.flush(), outbox.flush()]);
    expect(server.stored, ['x-1', 'x-2']);
    expect(await outbox.items(), isEmpty);
  });

  test('a refused item (4xx) leaves the queue and is never retried', () async {
    final server = _FakeServer([OutboxSendResult.refused]);
    final outbox = SuggestionOutbox(sender: server.send, retryDelay: const Duration(milliseconds: 40));
    await outbox.enqueue(bundleId: 'b', payload: _payload('bad-1'));
    await _settle(100);
    expect(server.posts.length, 1);
    expect(await outbox.items(), isEmpty);
  });

  test('items queued by b31/b32 (with their own endpoint) still go out', () async {
    final server = _FakeServer([]);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(SuggestionOutbox.storageKey, [
      '{"endpoint":"https://old","bundle_id":"b","payload":{"suggestion_id":"old-1","kind":"poll"}}',
    ]);
    await SuggestionOutbox(sender: server.send).flush();
    expect(server.stored, ['old-1']);
    expect(server.posts.single['endpoint'], SuggestionOutbox.defaultEndpoint);
  });
}
