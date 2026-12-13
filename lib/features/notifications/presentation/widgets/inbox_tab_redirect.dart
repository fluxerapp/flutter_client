import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/notifications/domain/inbox_tab.dart';
import 'package:fluxer_app/features/notifications/providers/inbox_tab_request_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

class InboxTabRedirect extends ConsumerStatefulWidget {
  const InboxTabRedirect({required this.tab, required this.child, super.key});

  final InboxTab tab;
  final Widget child;

  @override
  ConsumerState<InboxTabRedirect> createState() => _InboxTabRedirectState();
}

class _InboxTabRedirectState extends ConsumerState<InboxTabRedirect> {
  bool _redirecting = false;

  void _redirect() {
    if (_redirecting) {
      return;
    }
    _redirecting = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      ref.read(inboxTabRequestProvider.notifier).requested = widget.tab;
      GoRouter.of(context).go(RoutePaths.me);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool redirect =
        ref.watch(favoritesEnabledProvider) && !isMobileLayout(context);
    if (!redirect) {
      _redirecting = false;
      return widget.child;
    }
    _redirect();
    return const SizedBox.shrink();
  }
}
