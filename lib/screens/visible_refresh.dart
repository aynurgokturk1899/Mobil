import 'dart:async';

import 'package:material_ui/material_ui.dart';

mixin VisibleRefresh<T extends StatefulWidget> on State<T> {
  Timer? _timer;
  int _version = 0;
  bool _loading = false;

  void invalidateRefresh() => _version++;

  bool get _visible =>
      mounted &&
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
      ModalRoute.isCurrentOf(context) == true;

  void poll<R>(
    bool Function() enabled,
    Future<R> Function() load,
    void Function(R) apply,
  ) {
    _timer = Timer.periodic(const Duration(seconds: 10), (_) async {
      if (_loading || !_visible || !enabled()) return;
      final version = _version;
      _loading = true;
      try {
        final result = await load();
        if (_visible && enabled() && version == _version) {
          setState(() => apply(result));
        }
      } catch (_) {
        // Keep the last successful view until the next retry.
      } finally {
        _loading = false;
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
