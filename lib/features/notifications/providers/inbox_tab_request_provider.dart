import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/notifications/domain/inbox_tab.dart';

final NotifierProvider<InboxTabRequest, InboxTab?> inboxTabRequestProvider =
    NotifierProvider<InboxTabRequest, InboxTab?>(InboxTabRequest.new);

class InboxTabRequest extends Notifier<InboxTab?> {
  @override
  InboxTab? build() => null;

  InboxTab? get requested => state;

  set requested(InboxTab? tab) => state = tab;

  InboxTab? consume() {
    final InboxTab? tab = state;
    if (tab != null) {
      state = null;
    }
    return tab;
  }
}
