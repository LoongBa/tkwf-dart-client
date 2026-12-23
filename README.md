# tkwf-dart-client

TKWF Dart/Flutter client SDK monorepo (v4.10.169 / D07D §10 minimal slice).
Not published to pub.dev in the internal phase; consumers use a git or path dependency.

> **Related repositories / docs**:
> - TS client + shared contract IR extractor/TS emitter: [`LoongBa/tkwf-tsclient`](https://github.com/LoongBa/tkwf-tsclient)
> - ArkTS/HarmonyOS client SDK [`LoongBa/tkwf-arkts-client`](https://github.com/LoongBa/tkwf-arkts-client) (v4.10.170, independent public repo) shares the same `contract.ir.json` and `cross-sdk-vectors.json`; design/usage docs are `docs/D07E-RPC-ArkTS客户端SDK架构-设计方案.md` (v0.7) and `docs/G07G-RPC-远程过程调用-ArkTS客户端-使用指南.md` in the framework docs.
> - v4.10.172: Dart package `tkwf_dart_client` 0.2.0 — `cross-sdk-vectors.json` `fixtureVersion: 2` (events/retry vectors), unified retry exclusions `RATE_LIMITED/INVALID_ARGUMENT/CANCELLED/TIMEOUT` (take precedence over explicit `retryOn`), PKCE rejection sampling, `TkwfContractErrorCodes` generated in `registry.g.dart` for consumer `tkwf-codegen.json.errorCodes` (absent when empty); `TkwfContracts.clientErrorCodes` semantics unchanged.
> - **v4.10.188**: Dart package `tkwf_dart_client` **0.7.0** — full REST runtime (`TkwfRestTransport` consuming IR `restOperations`: route placeholders/query order/wrapper body/module prefixes/subDomain/urlMap/no-meta fail-loud/GET+HEAD body rejection), `TkwfRawResultTransport` mixin for flat responses, `TkwfOptions` REST configuration (`restPathPrefix/restUrlMap/restOperations/restModulePrefixes/restPrefixDiagnostics/restPrefixManifestPath/onRestPrefixDrift`; endpoint must be host root), **breaking** `TkwfUploadTransport.uploadFile(..., options: TkwfCallOptions?)` replacing `cancel:` (multipart via `BaseHttpTransport`); shared `fixtures/rest-vectors.json` `fixtureVersion: 2` (SHA-256 `27ECDB59…`); 326 tests.
> - **v4.10.185**: Dart package `tkwf_dart_client` **0.6.0** — host convenience methods (`loginAs/loginByPassword/loginByContext/loginSecure/registerSecure/loginByExternal/refreshJwt/logout/ping/queryRaw/mutate`) replace `cancel:` with `options: TkwfCallOptions?` (login-specific `crypto/iterations/onProgress` stay separate); `loginSecure`/`registerSecure` derive a deadline budget covering PBKDF2/HMAC/submit (exhausted → `TIMEOUT`, no submit); `TkwfExternalLoginTransport.loginByExternal/refreshToken` take `options`; shared fixture `fixtureVersion: 6` (`hostCallOptions` 7 cases). **Breaking** for callers using `cancel:`; `sdk_lab` updated.
> - **v4.10.184**: Dart package `tkwf_dart_client` **0.5.1** — scalar completeness hardening: `UnsignedByte` maps to `int` (`tkwfDecodeInt`) and `kDefaultScalarWires` gains `UnsignedByte: number` (aligned with `@tkwf/tsclient` 1.8.0 single-source scalar registry); IR `scalarWires` strict key set is enforced (IR missing `UnsignedByte` fails loud — re-extract with `@tkwf/tsclient` 1.8.0); fixtures updated (`dmp-merchant-contract.ir.json`, `examples/sdk_lab` contract IR); no breaking change for other scalars.
> - **v4.10.180**: Dart package `tkwf_dart_client` **0.5.0** — Decimal 标量单源化（ADR162）：`Decimal→String`（替代 `double`），`tkwfDecodeDecimal` 仅接受合法十进制字符串（number/bigint fail-loud），`DecimalFieldOperators<TFields>` 包装 `TkwfGraphQLRawLiteral.decimalValue` 构造期校验并输出无引号数字字面量；IR 新增 `scalarWires`/`operatorFamily:"decimal"` 解析与 emitter 一致性校验（`config.scalars` 不存在于 Dart，兜底表与 `kDefaultScalarWires` 等价）；`cross-sdk-vectors.json` `fixtureVersion:5`（`decimalFields`、非法 `"12."`、数值字符串响应）；示例契约重生成。**破坏性**：Decimal 属性 `double→String`、Decimal 字段操作符由 `NumberFieldOperators` 改为 `DecimalFieldOperators`（string 入参），需重跑 codegen 并适配消费方代码。
> - **v4.10.179**: Dart package `tkwf_dart_client` **0.4.1** — `cross-sdk-vectors.json` `fixtureVersion: 4` (`queryBuilder.enumFields: ["status"]`, bare enum literal expectations, `enum in list`/invalid name/string stays quoted vectors). `EnumFieldOperators` now emits `TkwfGraphQLRawLiteral.enumValue(...)` (unquoted GraphQL Name, e.g. `status: { eq: Active }`); invalid GraphQL names fail loud at predicate-construction time with `DomainClientError(INVALID_ARGUMENT)`, and `formatScalar` re-validates raw literals (unknown `kind` also `INVALID_ARGUMENT`). Ordinary string filters remain JSON-quoted.
> - **v4.10.174**: Dart package `tkwf_dart_client` **0.4.0** — `contract-manifest.json` gains top-level `restOperations` (IR `operations[].rest` metadata: method/route/moduleKey/moduleDefaultPrefix/subDomain?/subDomainRoutePrefix?/bindings; sorted by operation field; `{}` when none) and `ir.dart` parses/validates `rest` (closed method/source sets). **Breaking**: removed inert REST options `restPathPrefix`/`restUrlMap`/`restExplicitBodyQueries` from `TkwfOptions` and `TkwfRestTransport` (REST runtime remains explicit fail-loud, P2; full REST execution is a follow-up).
> - **v4.10.173**: Dart package `tkwf_dart_client` **0.3.0** — unified `TkwfCallOptions` (`cancelToken` / `timeoutMs` / `tenantId: TenantScopeValue?` / `idempotencyKey`); generated service methods and QueryBuilder terminal methods take `TkwfCallOptions? options` (replacing `cancelToken` parameter — breaking, rerun codegen); `TkwfCancelToken` adds `reason` / `onCancel` / `TkwfCancelLink` (first-wins timeout vs caller cancel; internal `tkwf:timeout` → `TIMEOUT`, caller `"timeout"` → `CANCELLED`); `executeRawGraphQL` takes `{options}` (replacing `{cancel}`); `cross-sdk-vectors.json` `fixtureVersion: 3` (`callOptions` + direct `idempotencyKey` retry vectors; `fake_async` dev dependency for deterministic cleanup tests); host convenience methods keep their existing `cancel` signature (no per-call timeout/tenant — boundary C-33).
> - v4.10.170 (ArkTS formalization) added additive optional IR fields (omitted when absent) and required **no Dart code or fixture changes**; the DMP-Lite IR snapshot and `cross-sdk-vectors.json` remain byte-identical/compatible.

## Packages

- `packages/tkwf_dart_client` — pure Dart runtime (`TkwfHost`, `DomainClientUser`,
  `GraphQLTransport`, retry/heartbeat, error model, `QueryBuilderBase`, event bus,
  host bridge, crypto) + IR-driven Dart code generator (`bin/codegen.dart`).
  REST runtime is implemented (v4.10.188): `TkwfRestTransport` consumes the
  shared IR `restOperations` metadata (wrapper/route/query/prefix diagnostics).
- `packages/tkwf_dart_flutter` — optional thin Flutter adapter (`TkwfScope`,
  `TkwfAuthNotifier`). No persistence, no transport logic.

## Repository layout

```text
packages/
  tkwf_dart_client/
    bin/codegen.dart                  CLI entry (contract + error-codes)
    contracts/error-codes.json        input for server error code constants
    lib/codegen/                      IR parser, emitters, CLI, naming rules
    lib/src/                          runtime SDK (GraphQL transport, host, query builder, ...)
    lib/src/generated/                generated error code constants (checked in)
    test/                             runtime + cross-SDK vectors + codegen contract tests
  tkwf_dart_flutter/
    lib/src/                          TkwfScope + TkwfAuthNotifier
    test/
fixtures/
  cross-sdk-vectors.json              shared byte-identically with tkwf-tsclient and tkwf-arkts-client
  rest-vectors.json                   shared REST vectors (fixtureVersion 2) byte-identically with TS/ArkTS/C#
  dmp-merchant-contract.ir.json       real DMP merchant contract IR snapshot
```

## Codegen

The generator consumes the shared contract IR produced by the TypeScript extractor
in `tkwf-tsclient` (`tkwf-contract extract`) and renders the Dart contract files
(`lib/contract/` in a consuming app, 8 files + `--check` drift gate):

```powershell
# 1) Refresh contract.ir.json from the backend repo:
#    tkwf-contract extract --schema ... --api-contract ... --error-codes ... --config ... --out contract.ir.json
# 2) Dart emitter (reads IR only):
dart run tkwf_dart_client:codegen --ir .TKWF/merchant/contract.ir.json --out lib/contract --check
```

Error code constants are generated from `contracts/error-codes.json` **inside this
SDK repository only** (consumers do not run this step; the checked-in constants ship
with the package):

```powershell
dart run tkwf_dart_client:codegen error-codes --input contracts/error-codes.json --out lib/src/generated/server_error_codes.g.dart --check
```

Generated contract files import the SDK via
`package:tkwf_dart_client/tkwf_dart_client.dart`, so they compile in any consuming
package (the codegen contract tests include a path-dependency consumer package).

`--check` compares the rendered output byte-for-byte (including CRLF drift) and fails
on missing, drifted, or unexpected `.g.dart` / `contract-manifest.json` files.

Consumer open business error codes (`tkwf-codegen.json.errorCodes`, SCREAMING_SNAKE,
max 128, unique, not colliding with framework/client canonical codes) are validated by
`tkwf-contract extract` and rendered (only when non-empty) into `registry.g.dart` as
`TkwfContractErrorCodes` (`static const` lowerCamel fields + `all`, sorted by code ASCII;
collision/reserved/`all`/`serverCodeMap`/Dart `Object` members (`hashCode`, `runtimeType`,
`toString`, `noSuchMethod`)/top-level conflicts fail-loud). Without declarations the 8-file
output is byte-identical to before. Retry exclusions are unified to
`RATE_LIMITED/INVALID_ARGUMENT/CANCELLED/TIMEOUT` (checked before `retryOn`), and
`randomCodeVerifier()` uses rejection sampling (`unbiasedLimit = 198`).

## Local verification

Pure Dart package:

```powershell
cd packages/tkwf_dart_client
dart pub get
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
dart test
```

Flutter adapter:

```powershell
cd packages/tkwf_dart_flutter
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test
```

CI (`.github/workflows/ci.yml`) runs the same checks on push/PR to `master`.
This repository does not use the framework's MinVer / tag flow.
