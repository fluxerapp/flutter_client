import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/media/network_restored.dart';
import 'package:fluxer_app/features/ui/media/reload_on_network_restored.dart';
import 'package:fluxer_app/material_ui.dart';

class _Probe extends StatefulWidget {
  const _Probe({required this.onInit});

  final VoidCallback onInit;

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}

void main() {
  testWidgets('only a failed child is rebuilt when the network returns', (
    WidgetTester tester,
  ) async {
    var loads = 0;
    var failing = true;
    await tester.pumpWidget(
      ReloadOnNetworkRestored(
        builder: (BuildContext context, VoidCallback onFailed) {
          if (failing) {
            onFailed();
          }
          return _Probe(onInit: () => loads++);
        },
      ),
    );
    expect(loads, 1);

    failing = false;
    NetworkRestored.instance.announce();
    await tester.pump();
    expect(loads, 2);

    NetworkRestored.instance.announce();
    await tester.pump();
    expect(loads, 2);

    await tester.pumpWidget(const SizedBox());
    NetworkRestored.instance.announce();
    expect(tester.takeException(), isNull);
  });
}
