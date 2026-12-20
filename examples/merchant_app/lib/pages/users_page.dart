import 'package:material_ui/material_ui.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_flutter/tkwf_dart_flutter.dart';

import '../contract/tkwf_contract.g.dart';
import '../src/error_text.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  static const int _pageSize = 5;

  late TkwfHost _host;
  bool _initialized = false;
  QueryBuilderBase<MerchantUserInfo>? _builder;
  TkwfPagedResponse<MerchantUserInfo>? _page;
  StoreInfoDto? _store;
  int? _storeOriginalHour;
  bool _loading = false;
  bool _mutatingStore = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _host = TkwfScope.of(context);
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _loadFirstPage();
    await _loadStore();
  }

  Future<void> _loadStore() async {
    try {
      final result = await _host.user
          .use<StoreInfoService>()
          .listStores(page: 1, pageSize: 1);
      if (!mounted) return;
      setState(() {
        final store = result.items.isEmpty ? null : result.items.first;
        _store = store;
        _storeOriginalHour ??= store?.crossNightHour;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = describeError(err));
    }
  }

  Future<void> _loadFirstPage() async {
    final builder = _host.user.query<MerchantUserInfo>()
      ..orderBy((f) => f.uId.asc())
      ..page(1, _pageSize);
    await _fetch(builder);
  }

  Future<void> _loadNextPage() async {
    final builder = _builder;
    if (builder == null) return;
    try {
      builder.nextPage();
    } catch (err) {
      if (mounted) setState(() => _error = describeError(err));
      return;
    }
    await _fetch(builder);
  }

  Future<void> _fetch(QueryBuilderBase<MerchantUserInfo> builder) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final page = await builder.toPage();
      if (!mounted) return;
      setState(() {
        _builder = builder;
        _page = page;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = describeError(err));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _toggleStoreHour() async {
    final store = _store;
    final original = _storeOriginalHour;
    if (store == null || original == null) return;
    setState(() {
      _mutatingStore = true;
      _error = null;
    });
    try {
      final target = store.crossNightHour == original ? original + 1 : original;
      final updated = await _host.user.use<StoreInfoService>().updateStore(
            storeId: store.id,
            crossNightHour: target,
          );
      if (!mounted) return;
      setState(() => _store = updated);
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = describeError(err));
    } finally {
      if (mounted) setState(() => _mutatingStore = false);
    }
  }

  Future<void> _logout() async {
    try {
      await _host.guest.logout();
    } catch (err) {
      if (mounted) setState(() => _error = describeError(err));
    }
    // Session cleared -> authChanges -> TkwfAuthNotifier -> GoRouter -> /login.
  }

  @override
  Widget build(BuildContext context) {
    final user = _host.currentUser;
    final page = _page;
    final nodes = page?.items ?? const <MerchantUserInfo>[];
    final hasNext = page?.pageInfo?.hasNextPage ?? false;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          user == null ? 'Merchant Users' : 'Merchant Users — ${user.userName}',
        ),
        actions: [
          IconButton(
            key: const Key('users-logout'),
            tooltip: '登出',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              page == null
                  ? '加载中…'
                  : '第 ${page.pageNumber} 页 · 共 ${page.totalCount} 条 '
                      '· hasNextPage=$hasNext',
              key: const Key('users-summary'),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                _error!,
                key: const Key('users-error'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (_loading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: nodes.length,
              itemBuilder: (_, index) {
                final item = nodes[index];
                return ListTile(
                  key: ValueKey('user-${item.uId}'),
                  title: Text(item.userName),
                  subtitle: Text('${item.nickName} · uId=${item.uId}'),
                  trailing: Text(item.isLocked ? '已锁定' : '正常'),
                );
              },
            ),
          ),
          if (_store != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 4,
                children: [
                  Text(
                    '门店 #${_store!.id} · 跨夜小时=${_store!.crossNightHour}',
                    key: const Key('store-summary'),
                  ),
                  OutlinedButton(
                    key: const Key('store-toggle-hour'),
                    onPressed: _mutatingStore ? null : _toggleStoreHour,
                    child: const Text('服务更新门店'),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  key: const Key('users-refresh'),
                  onPressed: _loading ? null : _loadFirstPage,
                  child: const Text('刷新第一页'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  key: const Key('users-next'),
                  onPressed: (_loading || !hasNext) ? null : _loadNextPage,
                  child: const Text('下一页'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
