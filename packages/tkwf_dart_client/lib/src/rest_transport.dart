import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import 'base_http_transport.dart';
import 'error.dart';
import 'event.dart';
import 'request.dart';
import 'transport.dart';

/// v4.10.188 (C-1): REST binding metadata (IR `operations[].rest.bindings`).
class TkwfRestBinding {
  const TkwfRestBinding({
    required this.name,
    required this.source,
    required this.wireName,
    required this.isBodyWrapper,
  });

  final String name;
  final String source;
  final String wireName;
  final bool isBodyWrapper;

  static TkwfRestBinding fromJson(Object? raw, String path) {
    if (raw is! Map) {
      throw DomainClientError(
        'REST metadata $path must be an object.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final name = raw['name'];
    final source = raw['source'];
    final wireName = raw['wireName'];
    final wrapper = raw['isBodyWrapper'];
    if (name is! String || wireName is! String) {
      throw DomainClientError(
        'REST metadata $path.name/wireName must be strings.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (source is! String) {
      throw DomainClientError(
        'REST metadata $path.source must be a string.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (wrapper is! bool) {
      throw DomainClientError(
        'REST metadata $path.isBodyWrapper must be a boolean.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    return TkwfRestBinding(
      name: name,
      source: source,
      wireName: wireName,
      isBodyWrapper: wrapper,
    );
  }
}

/// v4.10.188 (C-1): REST operation metadata (IR `operations[].rest` -> manifest `restOperations`).
class TkwfRestOperationMeta {
  const TkwfRestOperationMeta({
    required this.method,
    required this.route,
    required this.moduleKey,
    required this.moduleDefaultPrefix,
    required this.bindings,
    this.subDomain,
    this.subDomainRoutePrefix,
  });

  final String method;
  final String route;
  final String moduleKey;
  final String moduleDefaultPrefix;
  final String? subDomain;
  final String? subDomainRoutePrefix;
  final List<TkwfRestBinding> bindings;

  static TkwfRestOperationMeta fromJson(
    Object? raw,
    String path, {
    required String field,
  }) {
    if (raw is! Map) {
      throw DomainClientError(
        'REST metadata "$field" must be an object.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final method = raw['method'];
    final route = raw['route'];
    final moduleKey = raw['moduleKey'];
    final moduleDefaultPrefix = raw['moduleDefaultPrefix'];
    final subDomain = raw['subDomain'];
    final subDomainRoutePrefix = raw['subDomainRoutePrefix'];
    final bindingsRaw = raw['bindings'];
    if (method is! String ||
        route is! String ||
        moduleKey is! String ||
        moduleDefaultPrefix is! String) {
      throw DomainClientError(
        'REST metadata "$field" requires string method/route/moduleKey/moduleDefaultPrefix.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (subDomain != null && subDomain is! String) {
      throw DomainClientError(
        'REST metadata "$field".subDomain must be a string when present.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (subDomainRoutePrefix != null && subDomainRoutePrefix is! String) {
      throw DomainClientError(
        'REST metadata "$field".subDomainRoutePrefix must be a string when present.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if (bindingsRaw is! List) {
      throw DomainClientError(
        'REST metadata "$field".bindings must be an array.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final bindings = <TkwfRestBinding>[];
    for (var i = 0; i < bindingsRaw.length; i++) {
      bindings
          .add(TkwfRestBinding.fromJson(bindingsRaw[i], '$path.bindings[$i]'));
    }
    return TkwfRestOperationMeta(
      method: method,
      route: route,
      moduleKey: moduleKey,
      moduleDefaultPrefix: moduleDefaultPrefix,
      subDomain: subDomain as String?,
      subDomainRoutePrefix: subDomainRoutePrefix as String?,
      bindings: List.unmodifiable(bindings),
    );
  }
}

/// Parses `contract-manifest.json` -> `restOperations` map (strict; fail-loud).
Map<String, TkwfRestOperationMeta> parseTkwfRestOperations(
  Map<String, dynamic> manifest,
) {
  final raw = manifest['restOperations'];
  if (raw == null) return const <String, TkwfRestOperationMeta>{};
  if (raw is! Map) {
    throw DomainClientError(
      'contract-manifest.json restOperations must be an object.',
      TkwfErrorCodes.invalidArgument,
    );
  }
  final out = <String, TkwfRestOperationMeta>{};
  for (final entry in raw.entries) {
    final field = entry.key.toString();
    out[field] = TkwfRestOperationMeta.fromJson(
      entry.value,
      'restOperations["$field"]',
      field: field,
    );
  }
  return out;
}

/// v4.10.188 (C-1b): prefix drift item (four-end identical shape).
class TkwfRestPrefixDrift {
  const TkwfRestPrefixDrift({
    required this.kind,
    required this.scope,
    required this.moduleKey,
    required this.clientValue,
    required this.serverValue,
  });

  final String kind;
  final String? scope;
  final String? moduleKey;
  final String clientValue;
  final String? serverValue;

  Map<String, Object?> toJson() => <String, Object?>{
        'kind': kind,
        'scope': scope,
        'moduleKey': moduleKey,
        'clientValue': clientValue,
        'serverValue': serverValue,
      };
}

/// v4.10.188 (C-1b): runtime routing manifest (`GET /_tk/rest-routing`).
class TkwfRestRoutingManifest {
  const TkwfRestRoutingManifest({
    required this.restBasePath,
    required this.extensionRestBasePath,
    required this.modules,
  });

  final String restBasePath;
  final String extensionRestBasePath;
  final Map<String, String> modules;

  static TkwfRestRoutingManifest? tryParse(Object? raw) {
    if (raw is! Map) return null;
    final restBase = raw['restBasePath'];
    final extensionBase = raw['extensionRestBasePath'];
    final modulesRaw = raw['modules'];
    if (restBase is! String) return null;
    if (extensionBase != null && extensionBase is! String) return null;
    if (modulesRaw is! Map) return null;
    final modules = <String, String>{};
    for (final entry in modulesRaw.entries) {
      if (entry.value is! String) return null;
      modules[entry.key.toString()] = entry.value as String;
    }
    return TkwfRestRoutingManifest(
      restBasePath: restBase,
      extensionRestBasePath: extensionBase as String? ?? restBase,
      modules: modules,
    );
  }
}

String _normalizeSegment(String? value) => (value ?? '')
    .trim()
    .replaceAll(RegExp(r'^/+'), '')
    .replaceAll(RegExp(r'/+$'), '');

int _asciiCompare(String a, String b) => a.compareTo(b);

/// v4.10.188 (C-1b): four-end identical prefix drift comparator.
List<TkwfRestPrefixDrift> diffRestRouting({
  required TkwfRestRoutingManifest manifest,
  required String? pathPrefix,
  required Map<String, String>? restModulePrefixes,
  required Map<String, TkwfRestOperationMeta> operations,
}) {
  final ordered = operations.entries.toList()
    ..sort((a, b) => _asciiCompare(a.key, b.key));
  final drifts = <TkwfRestPrefixDrift>[];
  final clientBase = _normalizeSegment(pathPrefix);

  for (final scope in const ['default', 'extension']) {
    final relevant = ordered.where((e) =>
        ((e.value.moduleKey).isNotEmpty ? 'extension' : 'default') == scope);
    if (relevant.isEmpty) continue;
    final serverBase = _normalizeSegment(scope == 'extension'
        ? manifest.extensionRestBasePath
        : manifest.restBasePath);
    if (clientBase != serverBase) {
      drifts.add(TkwfRestPrefixDrift(
        kind: 'basePath',
        scope: scope,
        moduleKey: null,
        clientValue: clientBase,
        serverValue: serverBase,
      ));
    }
  }

  final moduleDefaults = <String, String>{};
  for (final entry in ordered) {
    final key = entry.value.moduleKey;
    if (key.isNotEmpty && !moduleDefaults.containsKey(key)) {
      moduleDefaults[key] = entry.value.moduleDefaultPrefix;
    }
  }
  for (final key in moduleDefaults.keys.toList()..sort(_asciiCompare)) {
    final clientRaw =
        restModulePrefixes != null && restModulePrefixes.containsKey(key)
            ? restModulePrefixes[key]!
            : moduleDefaults[key]!;
    final clientPrefix = _normalizeSegment(clientRaw);
    final hasServer = manifest.modules.containsKey(key);
    final serverPrefix =
        hasServer ? _normalizeSegment(manifest.modules[key]) : null;
    if (clientPrefix != serverPrefix) {
      drifts.add(TkwfRestPrefixDrift(
        kind: 'modulePrefix',
        scope: null,
        moduleKey: key,
        clientValue: clientPrefix,
        serverValue: serverPrefix,
      ));
    }
  }

  int kindRank(TkwfRestPrefixDrift d) => d.kind == 'basePath' ? 0 : 1;
  int cmp(String? a, String? b) => _asciiCompare(a ?? '', b ?? '');
  drifts.sort((a, b) => kindRank(a) - kindRank(b) != 0
      ? kindRank(a) - kindRank(b)
      : (cmp(a.scope, b.scope) != 0
          ? cmp(a.scope, b.scope)
          : cmp(a.moduleKey, b.moduleKey)));
  return drifts;
}

/// v4.10.188 (C-1): REST transport options (extends TransportOptions).
class TkwfRestTransportOptions extends TransportOptions {
  TkwfRestTransportOptions({
    required super.url,
    super.signHandler,
    super.onRequest,
    super.onResponse,
    super.retry,
    super.tenantId,
    super.tenantIdProvider,
    super.httpClient,
    this.pathPrefix = '/api',
    this.urlMap,
    this.restOperations,
    this.restModulePrefixes,
    this.restPrefixDiagnostics = 'warn',
    this.restPrefixManifestPath = '/_tk/rest-routing',
    this.onRestPrefixDrift,
  }) {
    if (restModulePrefixes != null) {
      for (final key in restModulePrefixes!.keys) {
        if (key.trim().isEmpty) {
          throw DomainClientError(
            'RestTransport restModulePrefixes contains an empty module key.',
            TkwfErrorCodes.invalidArgument,
          );
        }
        if (key != key.trim()) {
          throw DomainClientError(
            'RestTransport restModulePrefixes module key "$key" must not have '
            'leading or trailing whitespace.',
            TkwfErrorCodes.invalidArgument,
          );
        }
      }
    }
    if (restPrefixDiagnostics != 'off' &&
        restPrefixDiagnostics != 'warn' &&
        restPrefixDiagnostics != 'strict') {
      throw DomainClientError(
        'RestTransport restPrefixDiagnostics must be off|warn|strict.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    final uri = Uri.tryParse(url);
    if (uri == null ||
        (uri.scheme.toLowerCase() != 'http' &&
            uri.scheme.toLowerCase() != 'https') ||
        uri.host.isEmpty) {
      throw DomainClientError(
        'Invalid REST endpoint URL "$url": expected absolute http(s) host root URL.',
        TkwfErrorCodes.invalidArgument,
      );
    }
    if ((uri.path.isNotEmpty && uri.path != '/') ||
        uri.query.isNotEmpty ||
        uri.fragment.isNotEmpty) {
      throw DomainClientError(
        'REST endpoint URL "$url" must be a host root URL (no path/query/fragment); use '
        'restPathPrefix for path prefixes.',
        TkwfErrorCodes.invalidArgument,
      );
    }
  }

  final String pathPrefix;
  final Map<String, String>? urlMap;
  final Map<String, TkwfRestOperationMeta>? restOperations;
  final Map<String, String>? restModulePrefixes;
  final String restPrefixDiagnostics;
  final String restPrefixManifestPath;
  final void Function(List<TkwfRestPrefixDrift> drifts)? onRestPrefixDrift;
}

/// REST transport (v4.10.188 / C-1): authoritative IR `restOperations` execution.
class TkwfRestTransport extends BaseHttpTransport
    with TkwfRawResultTransport
    implements TkwfUploadTransport {
  TkwfRestTransport(this.restOptions) : super(restOptions);

  final TkwfRestTransportOptions restOptions;

  Future<TkwfRestRoutingManifest?>? _manifestTask;

  String get _baseUrl => restOptions.url.replaceAll(RegExp(r'/+$'), '');

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) async {
    final field = request.field;
    final variables = request.variables;
    final meta = restOptions.restOperations?[field];
    final headers = BaseHttpTransport.buildAuthHeaders(
        request.sessionKey, request.bearerToken);
    String method;
    String url;
    String? body;

    if (meta != null) {
      final upperMethod = meta.method.trim().toUpperCase();
      const methods = {'GET', 'POST', 'PUT', 'PATCH', 'DELETE'};
      if (!methods.contains(upperMethod)) {
        throw _argError(field, 'unsupported REST method "${meta.method}".');
      }
      method = upperMethod;
      if (meta.route.trim().isEmpty) {
        throw _argError(field, 'rest metadata route must be non-empty.');
      }
      final routeValues = <String, Object?>{};
      final queryItems = <MapEntry<String, Object?>>[];
      final bodyBindings = <TkwfRestBinding>[];
      for (final binding in meta.bindings) {
        final source = _normalizeSource(binding.source, field);
        final wireKey =
            binding.wireName.isNotEmpty ? binding.wireName : binding.name;
        switch (source) {
          case 'Route':
            routeValues[wireKey] = variables?[binding.name];
            break;
          case 'Query':
            queryItems.add(MapEntry(wireKey, variables?[binding.name]));
            break;
          case 'Body':
            bodyBindings.add(binding);
            break;
          case 'None':
            break;
        }
      }
      final wrapperMode = bodyBindings.any((b) => b.isBodyWrapper);
      if (wrapperMode && bodyBindings.any((b) => !b.isBodyWrapper)) {
        throw _argError(field, 'mixed IsBodyWrapper and plain Body bindings.');
      }
      if (!wrapperMode && bodyBindings.length > 1) {
        throw _argError(field, 'multiple Body bindings are not supported.');
      }

      final explicitPath = restOptions.urlMap?[field];
      String path;
      if (explicitPath != null) {
        path = _substituteRoute(explicitPath, routeValues, field);
      } else {
        final modulePrefix = restOptions.restModulePrefixes != null &&
                restOptions.restModulePrefixes!.containsKey(meta.moduleKey)
            ? restOptions.restModulePrefixes![meta.moduleKey]!
            : meta.moduleDefaultPrefix;
        final substituted = _substituteRoute(meta.route, routeValues, field);
        final subDomain = (meta.subDomain ?? '').isNotEmpty
            ? ((meta.subDomainRoutePrefix ?? '').isNotEmpty
                ? (meta.subDomainRoutePrefix ?? '')
                    .replaceAll(RegExp(r'^/+'), '')
                : meta.subDomain ?? '')
            : '';
        final segments = <String>[
          _normalizeSegment(restOptions.pathPrefix),
          _normalizeSegment(modulePrefix),
          _normalizeSegment(subDomain),
          substituted.replaceAll(RegExp(r'^/+'), ''),
        ].where((s) => s.isNotEmpty).toList();
        path = segments.isEmpty ? '/' : '/${segments.join('/')}';
      }
      path = _appendQuery(path, queryItems, field);

      Object? bodyValue;
      var hasBody = false;
      if (wrapperMode) {
        final wrapper = <String, Object?>{};
        for (final b in bodyBindings) {
          final key = b.wireName.isNotEmpty ? b.wireName : b.name;
          wrapper[key] = variables?[b.name];
        }
        bodyValue = wrapper;
        hasBody = true;
      } else if (bodyBindings.length == 1) {
        bodyValue = variables?[bodyBindings[0].name];
        hasBody = bodyValue != null;
      }
      if ((method == 'GET' || method == 'HEAD') && hasBody) {
        throw _argError(field, 'method $method cannot carry a JSON body.');
      }
      if (hasBody) {
        body = _encodeJson(bodyValue, field);
        headers['Content-Type'] = 'application/json';
      }
      url = '$_baseUrl$path';
      await _checkPrefixDiagnostics(field, meta);
    } else {
      final explicitPath = restOptions.urlMap?[field];
      if (explicitPath == null) {
        throw DomainClientError(
          'REST operation "$field" has no rest metadata; regenerate contract '
          'and pass restOperations (or provide explicit restUrlMap override).',
          TkwfErrorCodes.invalidArgument,
        );
      }
      // Legacy explicit urlMap escape (no meta): query -> GET query / mutation -> POST JSON body.
      if (request.kind == TkwfOperationKind.query) {
        method = 'GET';
        final query = <String, Object?>{
          ...?variables,
          if (request.selection != null && request.selection!.isNotEmpty)
            'fields': _selectionToFields(request.selection!),
        };
        final items = query.entries
            .map((e) => MapEntry<String, Object?>(e.key, e.value))
            .toList();
        url = '$_baseUrl${_appendQuery(explicitPath, items, field)}';
      } else {
        method = 'POST';
        body = _encodeJson(variables ?? const <String, Object?>{}, field);
        headers['Content-Type'] = 'application/json';
        url = '$_baseUrl$explicitPath';
      }
    }

    if (body == null) {
      headers.remove('Content-Type');
    }
    final timestamp = DateTime.now().toUtc().toIso8601String();
    final ctx = RequestContext(
      field: field,
      type: request.kind,
      variables: variables,
      variableTypes: request.variableTypes,
      callOptions: request.callOptions,
      timestamp: timestamp,
    );
    return executeHttp(
      (url: url, method: method, headers: headers, body: body),
      ctx,
    );
  }

  @override
  Map<String, dynamic> parseResponse(Object? json, int status) {
    if (json is Map) return Map<String, dynamic>.from(json);
    throw DomainClientError(
      'Malformed REST response (expected JSON object).',
      TkwfErrorCodes.invalidArgument,
      httpStatus: status,
    );
  }

  @override
  List<RpcEventData>? extractEvents(
    Object? json,
    Map<String, String> headers,
  ) {
    final raw = BaseHttpTransport.headerValue(headers, 'X-TKWF-Events');
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = base64UrlDecode(raw);
      final events = parseRpcEventEnvelope(decoded);
      return events.isEmpty ? null : events;
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>> executeRawGraphQL(
    String query, {
    String? sessionKey,
    String? bearerToken,
    TkwfCallOptions? options,
  }) async {
    throw DomainClientError(
      'QueryBuilder is GraphQL-only; REST transport does not support executeRawGraphQL.',
      TkwfErrorCodes.invalidArgument,
    );
  }

  @override
  Future<T> uploadFile<T>(
    String field,
    TkwfUploadFile file, {
    String fieldName = 'file',
    Map<String, String>? extraFields,
    String? sessionKey,
    String? bearerToken,
    T Function(Map<String, dynamic> json)? decode,
    TkwfCallOptions? options,
  }) async {
    final urlPath = restOptions.urlMap?[field] ??
        '${_normalizeSegment(restOptions.pathPrefix)}/$field';
    final url = '$_baseUrl${urlPath.startsWith('/') ? urlPath : '/$urlPath'}';
    final payload = TkwfMultipartPayload(
      fieldName: fieldName,
      fileName: file.filename,
      bytes: file.bytes,
      contentType: file.contentType,
      fields: extraFields ?? const <String, String>{},
    );
    await _checkPrefixDiagnostics(field, null);
    final ctx = RequestContext(
      field: field,
      type: TkwfOperationKind.mutation,
      callOptions: options,
      timestamp: DateTime.now().toUtc().toIso8601String(),
    );
    final headers = BaseHttpTransport.buildAuthHeaders(sessionKey, bearerToken)
      ..remove('Content-Type');
    final json = await executeHttp(
      (url: url, method: 'POST', headers: headers, body: payload),
      ctx,
    );
    return decode != null ? decode(json) : json as T;
  }

  Future<void> _checkPrefixDiagnostics(
    String field,
    TkwfRestOperationMeta? meta,
  ) async {
    final mode = restOptions.restPrefixDiagnostics;
    if (mode == 'off') return;
    _manifestTask ??= _fetchRoutingManifest();
    final manifest = await _manifestTask;
    if (manifest == null) {
      if (mode == 'strict') {
        throw DomainClientError(
          'REST routing manifest is unavailable at '
          '"${restOptions.restPrefixManifestPath}" (strict prefix diagnostics).',
          TkwfErrorCodes.invalidArgument,
        );
      }
      return;
    }
    final synthetic = meta ??
        const TkwfRestOperationMeta(
          method: 'POST',
          route: '',
          moduleKey: '',
          moduleDefaultPrefix: '',
          bindings: <TkwfRestBinding>[],
        );
    final drifts = diffRestRouting(
      manifest: manifest,
      pathPrefix: restOptions.pathPrefix,
      restModulePrefixes: restOptions.restModulePrefixes,
      operations: <String, TkwfRestOperationMeta>{field: synthetic},
    );
    if (drifts.isEmpty) return;
    final detail = drifts
        .map((d) => d.kind == 'basePath'
            ? "basePath[${d.scope}]: client='${d.clientValue}' server='${d.serverValue}'"
            : "modulePrefix[${d.moduleKey}]: client='${d.clientValue}' server='${d.serverValue ?? '<missing>'}'")
        .join('; ');
    final hint =
        ' — check TKWF:Api:RestBasePath / TKWF:Api:Modules:{Key}:Prefix and client restModulePrefixes/restPathPrefix.';
    if (mode == 'strict') {
      throw DomainClientError(
        'REST prefix drift detected before request: $detail$hint',
        TkwfErrorCodes.invalidArgument,
      );
    }
    developer.log('[tkwf] REST prefix drift (operation "$field"): $detail$hint',
        name: 'tkwf.rest');
    try {
      restOptions.onRestPrefixDrift?.call(drifts);
    } catch (_) {
      // Diagnostic callback failures are isolated.
    }
  }

  Future<TkwfRestRoutingManifest?> _fetchRoutingManifest() async {
    final path = restOptions.restPrefixManifestPath.startsWith('/')
        ? restOptions.restPrefixManifestPath
        : '/${restOptions.restPrefixManifestPath}';
    final injected = restOptions.httpClient;
    final client = injected is http.Client ? injected : http.Client();
    try {
      final uri = Uri.parse('$_baseUrl$path');
      final req = http.Request('GET', uri)
        ..headers['Accept'] = 'application/json';
      final streamed =
          await client.send(req).timeout(const Duration(seconds: 3));
      final response = await http.Response.fromStream(streamed);
      if (response.statusCode < 200 || response.statusCode >= 300) return null;
      return TkwfRestRoutingManifest.tryParse(jsonDecode(response.body));
    } catch (_) {
      return null;
    } finally {
      if (injected is! http.Client) {
        client.close();
      }
    }
  }

  static DomainClientError _argError(String field, String detail) =>
      DomainClientError(
          'REST operation "$field": $detail', TkwfErrorCodes.invalidArgument);

  static String _normalizeSource(String raw, String field) {
    switch (raw.trim().toLowerCase()) {
      case 'route':
        return 'Route';
      case 'query':
        return 'Query';
      case 'body':
        return 'Body';
      case 'none':
        return 'None';
      default:
        throw _argError(field, 'unsupported REST binding source "$raw".');
    }
  }

  static String _scalarString(Object? value, String field, String label) {
    if (value is String) return value;
    if (value is bool) return value ? 'true' : 'false';
    if (value is num) {
      if (value is double && !value.isFinite) {
        throw _argError(field, '$label must be a finite scalar.');
      }
      return value.toString();
    }
    if (value is BigInt) return value.toString();
    throw _argError(field, '$label must be a scalar value.');
  }

  static String _substituteRoute(
    String template,
    Map<String, Object?> routeValues,
    String field,
  ) {
    if (!template.contains('{')) return template;
    final out = StringBuffer();
    var i = 0;
    while (i < template.length) {
      final open = template.indexOf('{', i);
      if (open < 0) {
        out.write(template.substring(i));
        break;
      }
      final close = template.indexOf('}', open + 1);
      if (close < 0) {
        out.write(template.substring(i));
        break;
      }
      out.write(template.substring(i, open));
      var token = template.substring(open + 1, close).trim();
      if (token.startsWith('*')) {
        token = token.substring(1).trimLeft();
      }
      final candidates = <int>[
        for (final ch in const [':', '?', '=']) token.indexOf(ch),
      ].where((idx) => idx >= 0).toList();
      final nameEnd =
          candidates.isEmpty ? -1 : candidates.reduce((a, b) => a < b ? a : b);
      final name = (nameEnd >= 0 ? token.substring(0, nameEnd) : token).trim();
      if (name.isEmpty) {
        out.write(template.substring(open, close + 1));
        i = close + 1;
        continue;
      }
      if (!routeValues.containsKey(name) || routeValues[name] == null) {
        throw _argError(
          field,
          'route placeholder "{$token}" is missing a route value for '
          'parameter "$name".',
        );
      }
      final scalar = _scalarString(
        routeValues[name],
        field,
        'route placeholder "{$token}" parameter "$name"',
      );
      out.write(Uri.encodeComponent(scalar));
      i = close + 1;
    }
    return out.toString();
  }

  static String _appendQuery(
    String path,
    List<MapEntry<String, Object?>> queryItems,
    String field,
  ) {
    if (queryItems.isEmpty) return path;
    final out = StringBuffer(path);
    final separator = path.contains('?') ? '&' : '?';
    var first = true;
    for (final item in queryItems) {
      final value = item.value;
      if (value == null) continue;
      final scalar =
          _scalarString(value, field, 'query parameter "${item.key}"');
      out.write(first ? separator : '&');
      first = false;
      out.write('${item.key}=${Uri.encodeComponent(scalar)}');
    }
    return out.toString();
  }

  static String _encodeJson(Object? value, String field) {
    try {
      return jsonEncode(value);
    } catch (err) {
      throw DomainClientError(
        'REST operation "$field": request body is not JSON-serializable ($err).',
        TkwfErrorCodes.invalidArgument,
        cause: err,
      );
    }
  }

  static String _selectionToFields(String selection) {
    return selection
        .replaceAll(RegExp(r'[{}]'), '')
        .replaceAll(',', ' ')
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .join(',');
  }
}
