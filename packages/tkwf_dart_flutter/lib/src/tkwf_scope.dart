import 'package:flutter/widgets.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

/// Exposes an application-scoped [TkwfHost] to the widget tree.
///
/// ```dart
/// runApp(TkwfScope(host: host, child: const App()));
/// ```
class TkwfScope extends InheritedWidget {
  const TkwfScope({
    super.key,
    required this.host,
    required super.child,
  });

  final TkwfHost host;

  /// Looks up the nearest [TkwfScope] host; throws a [FlutterError] when absent.
  static TkwfHost of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TkwfScope>();
    if (scope == null) {
      throw FlutterError(
        'TkwfScope.of() called with a context that does not contain a '
        'TkwfScope.\n'
        'Wrap the application (or the relevant subtree) in '
        'TkwfScope(host: host, child: ...).',
      );
    }
    return scope.host;
  }

  /// Looks up the nearest [TkwfScope] host without throwing when absent.
  static TkwfHost? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TkwfScope>()?.host;
  }

  /// Runs [body] with an explicit three-state tenant override.
  ///
  /// Delegates to [TkwfTenantScope.runWithTenantValue]; [host] identifies the
  /// application host for call-site clarity (the override itself is ambient
  /// to the current [Zone]/task and applies to every host called inside it).
  static R runWithTenantValue<R>(
    TkwfHost host,
    TenantScopeValue value,
    R Function() body,
  ) {
    return TkwfTenantScope.runWithTenantValue(value, body);
  }

  /// Convenience overload: null/blank suppresses `X-Tenant-Id`, non-empty
  /// sends that id. Delegates to [TkwfTenantScope.runWithTenant]; the override
  /// is Zone/task-scoped (applies to every host called inside [body]), not
  /// scoped to [host].
  static R runWithTenant<R>(
    TkwfHost host,
    String? tenantId,
    R Function() body,
  ) {
    return TkwfTenantScope.runWithTenant(tenantId, body);
  }

  @override
  bool updateShouldNotify(TkwfScope oldWidget) => oldWidget.host != host;
}
