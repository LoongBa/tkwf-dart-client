# sdk_lab — Dart/Flutter SDK 场景实验室

离线、可自动化、可选的 SDK 行为实验室，配套 `tkwf_dart_client` / `tkwf_dart_flutter`。
与 `examples/merchant_app` 分工：**merchant_app = 真实 DMP 后端最小切片**；
**sdk_lab = 自持小契约 + mock/wire 双传输 + 缺口测试 + 交互演示**。

## 基线

- `tkwf_dart_client` 0.6.0；共享夹具 `cross-sdk-vectors.json` **fixtureVersion 6**
- 契约：自持（`fixtures/contract/`），`contract.ir.json` 为唯一契约源
- generator：`tkwf_dart_codegen v0.1.0`；`contractHash` / `schemaHash` 见
  `lib/lab/lab_fixture_meta.dart` 与 `fixtures/contract/PROVENANCE.md`

## 运行

```powershell
$env:SCOOP='F:\_Dev\_Scoop_'
$dart='F:\_Dev\_Scoop_\apps\dart\current\bin\dart.exe'
$flutter='F:\_Dev\_Scoop_\apps\flutter\current\bin\flutter.bat'
Set-Location F:\LoongBa_Git\tkwf-dart-client\examples\sdk_lab
New-Item -ItemType Directory -Force -Path build | Out-Null
& $flutter pub get
& $dart run tkwf_dart_client:codegen --ir fixtures/contract/contract.ir.json --out lib/contract --check
& $dart format --output=none --set-exit-if-changed lib\main.dart lib\app.dart lib\pages lib\lab tool test
& $flutter analyze --fatal-infos
& $flutter test --reporter json > build\flutter-test-results.json
& $dart run tool\scenario_runner.dart
```

- `flutter test` 是**唯一权威自动化入口**（`--reporter json` 为 CI 产物；`--plain-name "[C4]"` 可按矩阵筛选）。
- `tool/scenario_runner.dart` 只是便捷冒烟：调用同一组场景函数，无独立断言/JSON schema。
- `lib/contract/` 是字节门禁产物：**不要格式化/手改**；`--check` 校验漂移。
- `lib/lab/**` 禁止 import Flutter（`test/lab_import_boundary_test.dart` 结构守卫）。

## 目录

```text
lib/
  main.dart / app.dart            # boot + GoRouter 守卫（TkwfAuthNotifier）
  lab/                            # 纯 Dart：host 工厂、mock/wire 后端、场景函数
  pages/                          # 交互演示（登录/请求/查询/错误/存储）
  contract/                       # codegen 生成 8 文件（勿手改）
fixtures/contract/                # 自持契约四件套 + IR + PROVENANCE
tool/                             # scenario_runner / refresh_contract / 真实后端委托
test/                             # lab cases + widget/lifecycle + 契约/夹具指纹
```

## 传输模式（重要）

| 模式 | 机制 | 用途 |
|---|---|---|
| `mock` | `TkwfMockTransport` | UI 场景、会话/错误/查询（**不经过**重试/超时/头部管线） |
| `wire` | `GraphQLTransport` + `http/testing` `MockClient` | C3 重试/超时/取消/租户头/幂等键（真实管线） |

`LabHostFactory.wire` 运行时会断言 `host.transport is GraphQLTransport`，防止误用 mock 产生假绿。

## 测试矩阵（缺口视角）

| 矩阵 | 用例 | 说明 |
|---|---|---|
| C1 | C1-01..03 | 重启恢复（生成类型查询）、dispose 幂等/关流、bootstrap 前 fail-loud |
| C2 | C2-01..06 | 并发 401 单次清理、wire 401 归一、安全登录阶段、外部 JWT 保留、凭据失败不清会话、登出 |
| C3 | C3-01..05 | tenant 三态优先级、取消/超时 first-wins、query/mutation/429 重试排除、幂等键不上 wire |
| C4 | C4-01..07 | pageInfo 游标、`page(n>1)` fail-loud、游标失效、enum/Decimal 裸字面量、严格 select、未注册 fail-loud |
| C5/C6 | C5-01..03 / C6-01..02 | ProblemDetails/429/GraphQL AUTH_FAILED 呈现、事件 data 归一与退订 |
| C7 | C7-01..02 | 登录写失败不伪造已登录、损坏会话清理+诊断 |
| C8 | widget_lifecycle_test | 守卫（登录/过期）、429 倒计时 dispose、多页面单 host |
| C9 | contract_manifest_test | manifest REST 元数据、源→IR 双指纹、`--check` 正/负路径 |
| C10 | fixture_fingerprint_test | 共享夹具版本 + SHA-256、生成 enum/Decimal 语义 |
| C11 | 真实后端 | 委托 `merchant_app`（见下） |
| C12 | C12-01 | 1000 事件隔离 + `clear()` 行为断言 |

全量：`flutter test` **41** 项（29 场景 + 6 契约 + 2 夹具 + 1 边界 + 3 widget）。

## 契约刷新

```powershell
$env:TKWF_TSCLIENT_CLI = '<tkwf-tsclient>/dist/cli/tkwf-contract.js'
pwsh tool/refresh_contract.ps1
# 更新 PROVENANCE.md 与 lib/lab/lab_fixture_meta.dart 的哈希常量
```

契约为何自持：`tkwf-tsclient/test-fixtures/parity` 的连接类型**没有 `pageInfo`**，而运行时
`compileGraphQL()` 无条件请求 `pageInfo`；用 parity 验证分页会假绿。详见
`_TKWF/docs/Dart/Dart客户端SDK测试项目-详细设计-2026-12-22.md` §一 V7。

## 真实后端（不阻塞 CI）

```powershell
$env:TKWF_ENDPOINT='http://localhost:5156/graphql'
dart run tool/real_backend_delegate.dart   # 委托 examples/merchant_app 走查
```

**已验证（2026-12-22）**：DMP-Lite Merchant WebApi 监听 `http://localhost:5156` 时 `WALKTHROUGH PASS`（登录/分页/Service mutation/错误/过期/登出/冷启动恢复，globalErrors=0）。证据见 `_TKWF/docs/Dart/Dart客户端SDK测试项目-真实后端走查-2026-12-22.md`。

DMP 既有边界（`useSecureLogin=false`、History/Idempotent 未注册、`.select` 严格解码）
见 `examples/merchant_app/README.md`，不在 sdk_lab 重复踩。

## 共享夹具

`test/fixture_fingerprint_test.dart` 只做**单仓指纹守卫**（版本 + SHA-256）；三仓字节一致由
各自 CI 与 lockstep 提交保证，sdk_lab 不复制第二份夹具、也不在单仓伪造"三仓一致"断言。

## 边界

- 不实现 REST 执行 / 外部 IdP / 上传（P2，仅 fail-closed）。
- 不修改 SDK 生产代码以"方便测试"；发现缺陷进 `_TKWF/docs/Dart/` 问题台账（A/F 编号）。
- 无平台目录（android/ios/…）；桌面/真机演示按需临时 `flutter create .`（不入库）。

