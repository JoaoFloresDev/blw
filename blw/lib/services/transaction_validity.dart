import 'dart:convert';

import 'package:in_app_purchase/in_app_purchase.dart';

/// Whether a StoreKit transaction delivered on the purchase stream still
/// grants access: not revoked (refund / Family Sharing removal) and, for a
/// subscription, not past its expiry.
///
/// StoreKit 2 replays old transactions on `Transaction.updates` (a lapsed
/// subscription on a fresh install, for instance) with status `purchased`.
/// Without this check such a replay unlocked premium for free and closed the
/// paywall on its own (report 2026-12-08_paywall-skip-lapsed).
///
/// Reads the transaction's `jsonRepresentation` (localVerificationData), then
/// falls back to the JWS payload (serverVerificationData). When neither says
/// anything about expiry or revocation the transaction is treated as active,
/// so a paying user is never locked out by data we can't read.
class TransactionValidity {
  // MARK: - Public API
  /// Whether [purchase] grants premium. A `restored` transaction under
  /// StoreKit 2 comes from `Transaction.currentEntitlements`, which Apple
  /// already filtered (no expired, no refunded) and which KEEPS a
  /// subscription in its billing grace period even though its expiresDate
  /// has passed — so only a revocation can refuse it. Everything else (the
  /// `purchased` replays of Transaction.updates) needs [isActive].
  /// Gate: test/entitlement_never_lose_premium_test.dart (e).
  static bool grantsAccess(
    PurchaseDetails purchase, {
    required bool restoreListsCurrentEntitlements,
    DateTime? now,
  }) {
    if (purchase.status == PurchaseStatus.restored &&
        restoreListsCurrentEntitlements) {
      final payload = _payload(purchase.verificationData);
      return payload == null || _millis(payload['revocationDate']) == null;
    }
    return isActive(purchase, now: now);
  }

  static bool isActive(PurchaseDetails purchase, {DateTime? now}) {
    final payload = _payload(purchase.verificationData);
    if (payload == null) return true;
    if (_millis(payload['revocationDate']) != null) return false;
    final expires = _millis(payload['expiresDate']);
    if (expires == null) return true;
    final reference = now ?? DateTime.now();
    return DateTime.fromMillisecondsSinceEpoch(expires).isAfter(reference);
  }

  // MARK: - Parsing
  static Map<String, dynamic>? _payload(PurchaseVerificationData data) {
    final local = _decodeJson(data.localVerificationData);
    if (local != null && _hasDates(local)) return local;
    final jws = _decodeJws(data.serverVerificationData);
    if (jws != null && _hasDates(jws)) return jws;
    return local ?? jws;
  }

  static bool _hasDates(Map<String, dynamic> map) =>
      map.containsKey('expiresDate') || map.containsKey('revocationDate');

  static Map<String, dynamic>? _decodeJson(String raw) {
    if (raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static Map<String, dynamic>? _decodeJws(String raw) {
    final parts = raw.split('.');
    if (parts.length != 3) return null;
    try {
      final normalized = base64Url.normalize(parts[1]);
      return _decodeJson(utf8.decode(base64Url.decode(normalized)));
    } catch (_) {
      return null;
    }
  }

  /// Apple sends dates as milliseconds since epoch (sometimes as a double).
  static int? _millis(Object? value) {
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
