# merchant_app — Dart/Flutter 客户端最小切片示例

面向 DMP-Lite Merchant WebApi 的真实后端示例（对应 `D07D` §10.1 第 4 条与 §10.3 走查）。
演示：`TkwfHost` + `bootstrap` + `TkwfScope` + `TkwfAuthNotifier` 驱动的 GoRouter 守卫、
密码登录、`QueryBuilder` 游标分页列表、`StoreInfoService` mutation、错误/会话过期跳登录、登出。

## 目录

- `lib/contract/`：`tkwf_dart_client:codegen` 生成的 8 个契约产物（勿手改；由 `--check` 门禁）。
- `lib/main.dart` / `lib/app.dart`：宿主初始化与 GoRouter 守卫（`refreshListenable: TkwfAuthNotifier`）。
- `lib/pages/login_page.dart`、`lib/pages/users_page.dart`：登录页与分页/门店 mutation 页面。
- `tool/real_backend_walkthrough.dart`：真实 WebApi 自动走查（登录/分页/service mutation/错误/过期/登出/冷启动恢复）。
- `test/merchant_app_test.dart`：widget 测试（`TkwfMockTransport` 驱动完整守卫与交互链路）。

## 运行（真实 DMP-Lite Merchant WebApi 监听 `http://localhost:5156/graphql`）

```powershell
$env:SCOOP='F:\_Dev\_Scoop_'
$dart='F:\_Dev\_Scoop_\apps\dart\current\bin\dart.exe'
$flutter='F:\_Dev\_Scoop_\apps\flutter\current\bin\flutter.bat'
Set-Location F:\LoongBa_Git\tkwf-dart-client\examples\merchant_app
& $flutter pub get
& $dart run tool/real_backend_walkthrough.dart   # 期望 WALKTHROUGH PASS
& $flutter test
& $flutter analyze --fatal-infos
```

WebApi 也可用 `--dart-define=TKWF_ENDPOINT=...`（走查 `TKWF_ENDPOINT` / App `TKWF_ENDPOINT`）覆盖端点；
`TKWF_SECURE_LOGIN=true` 可切到安全登录（DMP-Lite Merchant 当前 `useSecureLogin:false`，见下）。

## 契约刷新与校验

```powershell
# 在 packages/tkwf_dart_client 目录：
dart run tkwf_dart_client:codegen `
  --ir ..\..\fixtures\dmp-merchant-contract.ir.json `
  --out ..\..\examples\merchant_app\lib\contract --check
```

- `lib/contract/` 按生成器字节原样落盘（未经过 `dart format`）；修改契约请重新生成，不要格式化生成物，
  否则 `--check` 会报漂移。源码目录（`lib/main.dart`、`lib/app.dart`、`lib/pages`、`lib/src`、`tool`、`test`）
  保持 `dart format --output=none --set-exit-if-changed` 通过。

## 示例边界（DMP-Lite 后端现状）

1. **`useSecureLogin: false`**：DMP-Lite Merchant 的 secure 登录路径（`SecurePassword`）当前抛
   `NotSupportedException`，与 TS e2e 一致使用 `loginByPassword`。SDK 侧安全登录由 `tkwf_dart_client` 测试覆盖。
2. **mutation 选用 `StoreInfoService.listStores` + `updateStore`**：`MerchantUserService.lock/unlock`
   带 `[EntityHistoryFilter]` + `[IdempotentFilter]`，而 DMP-Lite 未注册 `IEntityHistoryStore` /
   `ICacheProvider`，真实调用返回 `DomainClientError(SERVICE_NOT_CONFIGURED, "History:IEntityHistoryStore")`。
   示例改为对已有门店切换 `crossNightHour` 并还原，验证 Service 调用、DTO 解码与鉴权边界，不修改 DMP-Lite 后端配置。
3. **不使用 `.select(...)` 子集字段**：生成模型 `fromJson` 严格按 schema 全字段解码；`select` 仅裁剪
   GraphQL selection，会让未选中的必填标量解码失败（`INVALID_ARGUMENT`）。首期示例统一按默认全字段查询，
   该设计张力登记在审核报告/后续迭代。
4. **真实后端走查证据**：`WALKTHROUGH PASS` 输出见
   `_TKWF/docs/02-迭代开发/V4/v4.10.169-*走查证据*.md` 与审核报告；走查包含匿名 mutation 拒绝、
   失效 sessionKey 401 清会话、冷启动 storage 恢复等负路径。
