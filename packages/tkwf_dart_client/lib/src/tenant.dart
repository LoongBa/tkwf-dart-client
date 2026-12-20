import 'dart:async';

/// Three-state tenant propagation value (ADR36 scenario B / G14).
sealed class TenantScopeValue {
  const TenantScopeValue();
}

/// No Zone override: fall back to host/transport `tenantId` / `tenantIdProvider`.
class TenantInherit extends TenantScopeValue {
  const TenantInherit();
}

/// Explicitly suppress `X-Tenant-Id` for the current Zone.
class TenantSuppress extends TenantScopeValue {
  const TenantSuppress();
}

/// Send a specific tenant id for the current Zone.
class TenantSpecific extends TenantScopeValue {
  const TenantSpecific(this.id);

  final String id;
}

/// Zone-scoped tenant override. Dart [Zone] values propagate automatically
/// through async work and isolates the override from other concurrent scopes;
/// no global static state is used.
class TkwfTenantScope {
  TkwfTenantScope._();

  static final Object _zoneKey = Object();

  /// Current override (defaults to [TenantInherit] when outside any scope).
  static TenantScopeValue current() {
    final value = Zone.current[_zoneKey];
    if (value is TenantScopeValue) return value;
    return const TenantInherit();
  }

  /// Runs [body] with an explicit three-state tenant override
  /// ([TenantInherit] / [TenantSuppress] / [TenantSpecific]).
  ///
  /// The override lives in the ambient [Zone] (task/async-scope, not per
  /// [TkwfHost]): every host called inside [body] sees it. Use
  /// `const TenantInherit()` to re-inherit `tenantId` / `tenantIdProvider`
  /// inside an outer suppress/specific scope.
  static R runWithTenantValue<R>(TenantScopeValue value, R Function() body) {
    return runZoned(body, zoneValues: {_zoneKey: value});
  }

  /// Convenience overload: a null or blank [tenantId] suppresses `X-Tenant-Id`;
  /// a non-empty value sends that id. Use [runWithTenantValue] when the
  /// explicit three-state semantics are needed.
  static R runWithTenant<R>(String? tenantId, R Function() body) {
    final trimmed = tenantId?.trim();
    final TenantScopeValue scope = (trimmed == null || trimmed.isEmpty)
        ? const TenantSuppress()
        : TenantSpecific(trimmed);
    return runWithTenantValue(scope, body);
  }
}
