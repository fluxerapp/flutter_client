import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';

const String _kSinkNamePrefix = 'fluxer_screen_audio_';
const String kLinuxScreenAudioMutedKey = '__muted__';
const Duration _kCommandTimeout = Duration(seconds: 2);
const Duration _kResyncDebounce = Duration(milliseconds: 120);

@immutable
class LinuxAudioPlaybackApp {
  const LinuxAudioPlaybackApp({required this.key, required this.displayName});

  final String key;
  final String displayName;

  @override
  bool operator ==(Object other) =>
      other is LinuxAudioPlaybackApp &&
      other.key == key &&
      other.displayName == displayName;

  @override
  int get hashCode => Object.hash(key, displayName);
}

@immutable
class PipeWirePort {
  const PipeWirePort({
    required this.id,
    required this.nodeId,
    required this.direction,
    required this.name,
    required this.channel,
  });

  final int id;
  final int nodeId;
  final String direction;
  final String name;
  final String channel;
}

@immutable
class PipeWirePlaybackNode {
  const PipeWirePlaybackNode({
    required this.id,
    required this.appKey,
    required this.displayName,
    required this.outputPorts,
  });

  final int id;
  final String appKey;
  final String displayName;
  final List<PipeWirePort> outputPorts;
}

@immutable
class PipeWireGraphSnapshot {
  const PipeWireGraphSnapshot({
    required this.playbackNodes,
    required this.sinkInputPorts,
    required this.existingLinks,
  });

  final List<PipeWirePlaybackNode> playbackNodes;
  final List<PipeWirePort> sinkInputPorts;
  final Set<(int, int)> existingLinks;
}

Map<String, String> _cLocaleEnv() => <String, String>{
  ...Platform.environment,
  'LC_ALL': 'C',
};

String _stringProp(Map<String, Object?> props, String key) {
  final Object? value = props[key];
  return value == null ? '' : value.toString().trim();
}

/// True when a PipeWire node belongs to Fluxer Oxygen itself (call playback,
/// sound effects, or our own screen-audio null sink) and must never be looped
/// back into the screen-share audio stream.
bool isFluxerOwnAudioNode(
  Map<String, Object?> props, {
  String? flatpakId,
  int? currentPid,
}) {
  final String nodeName = _stringProp(props, 'node.name');
  if (nodeName.startsWith(_kSinkNamePrefix)) {
    return true;
  }
  final String portalAppId = _stringProp(props, 'pipewire.access.portal.app_id');
  if (flatpakId != null &&
      flatpakId.isNotEmpty &&
      portalAppId == flatpakId) {
    return true;
  }
  if (portalAppId.startsWith('com.fluxer.oxygen')) {
    return true;
  }
  final String binary = _stringProp(props, 'application.process.binary');
  if (binary == 'fluxer_oxygen') {
    return true;
  }
  if (currentPid != null &&
      _stringProp(props, 'application.process.id') == '$currentPid') {
    return true;
  }
  final String appName = _stringProp(props, 'application.name');
  if (appName == 'Fluxer Oxygen' ||
      appName == 'Fluxer Oxygen Canary' ||
      appName == 'Fluxer Oxygen Local') {
    return true;
  }
  return false;
}

String _playbackAppKey(Map<String, Object?> props) {
  final String portalAppId = _stringProp(props, 'pipewire.access.portal.app_id');
  if (portalAppId.isNotEmpty) {
    return 'app:$portalAppId';
  }
  final String binary = _stringProp(props, 'application.process.binary');
  if (binary.isNotEmpty) {
    return 'bin:$binary';
  }
  final String appName = _stringProp(props, 'application.name');
  if (appName.isNotEmpty) {
    return 'name:$appName';
  }
  return 'node:${_stringProp(props, 'node.name')}';
}

String _playbackAppDisplayName(Map<String, Object?> props) {
  final String appName = _stringProp(props, 'application.name');
  if (appName.isNotEmpty) {
    return appName;
  }
  final String nodeDesc = _stringProp(props, 'node.description');
  if (nodeDesc.isNotEmpty) {
    return nodeDesc;
  }
  final String binary = _stringProp(props, 'application.process.binary');
  if (binary.isNotEmpty) {
    return binary;
  }
  return _stringProp(props, 'node.name');
}

PipeWireGraphSnapshot parsePipeWireGraph(
  String pwDumpJson, {
  String? sinkName,
  String? flatpakId,
  int? currentPid,
}) {
  final Object? decoded = jsonDecode(pwDumpJson);
  if (decoded is! List<Object?>) {
    return const PipeWireGraphSnapshot(
      playbackNodes: <PipeWirePlaybackNode>[],
      sinkInputPorts: <PipeWirePort>[],
      existingLinks: <(int, int)>{},
    );
  }
  int? sinkNodeId;
  final Map<int, ({String key, String name})> playbackMeta =
      <int, ({String key, String name})>{};
  final Map<int, List<PipeWirePort>> outPortsByNode =
      <int, List<PipeWirePort>>{};
  final List<PipeWirePort> sinkInputs = <PipeWirePort>[];
  final Set<(int, int)> links = <(int, int)>{};

  for (final Object? raw in decoded) {
    if (raw is! Map<Object?, Object?>) {
      continue;
    }
    final String? type = raw['type'] as String?;
    final int? id = (raw['id'] as num?)?.toInt();
    final Object? infoRaw = raw['info'];
    if (type == null || id == null || infoRaw is! Map<Object?, Object?>) {
      continue;
    }
    if (type == 'PipeWire:Interface:Link') {
      final int? outPort = (infoRaw['output-port-id'] as num?)?.toInt();
      final int? inPort = (infoRaw['input-port-id'] as num?)?.toInt();
      if (outPort != null && inPort != null) {
        links.add((outPort, inPort));
      }
      continue;
    }
    final Object? propsRaw = infoRaw['props'];
    if (propsRaw is! Map<Object?, Object?>) {
      continue;
    }
    final Map<String, Object?> props = <String, Object?>{
      for (final MapEntry<Object?, Object?> entry in propsRaw.entries)
        if (entry.key is String) entry.key! as String: entry.value,
    };
    if (type == 'PipeWire:Interface:Node') {
      final String nodeName = _stringProp(props, 'node.name');
      if (sinkName != null && nodeName == sinkName) {
        sinkNodeId = id;
        continue;
      }
      if (_stringProp(props, 'media.class') == 'Stream/Output/Audio' &&
          !isFluxerOwnAudioNode(
            props,
            flatpakId: flatpakId,
            currentPid: currentPid,
          )) {
        final String display = _playbackAppDisplayName(props);
        if (display.isNotEmpty) {
          playbackMeta[id] = (key: _playbackAppKey(props), name: display);
        }
      }
    }
  }

  for (final Object? raw in decoded) {
    if (raw is! Map<Object?, Object?> ||
        raw['type'] != 'PipeWire:Interface:Port') {
      continue;
    }
    final int? id = (raw['id'] as num?)?.toInt();
    final Object? infoRaw = raw['info'];
    if (id == null || infoRaw is! Map<Object?, Object?>) {
      continue;
    }
    final Object? propsRaw = infoRaw['props'];
    if (propsRaw is! Map<Object?, Object?>) {
      continue;
    }
    final Map<String, Object?> props = <String, Object?>{
      for (final MapEntry<Object?, Object?> entry in propsRaw.entries)
        if (entry.key is String) entry.key! as String: entry.value,
    };
    final int? nodeId = (props['node.id'] as num?)?.toInt();
    if (nodeId == null) {
      continue;
    }
    final String direction = _stringProp(props, 'port.direction');
    final PipeWirePort port = PipeWirePort(
      id: id,
      nodeId: nodeId,
      direction: direction,
      name: _stringProp(props, 'port.name'),
      channel: _stringProp(props, 'audio.channel'),
    );
    if (sinkNodeId != null && nodeId == sinkNodeId && direction == 'in') {
      sinkInputs.add(port);
    } else if (playbackMeta.containsKey(nodeId) && direction == 'out') {
      (outPortsByNode[nodeId] ??= <PipeWirePort>[]).add(port);
    }
  }

  final List<PipeWirePlaybackNode> nodes = <PipeWirePlaybackNode>[
    for (final MapEntry<int, ({String key, String name})> entry
        in playbackMeta.entries)
      PipeWirePlaybackNode(
        id: entry.key,
        appKey: entry.value.key,
        displayName: entry.value.name,
        outputPorts: outPortsByNode[entry.key] ?? const <PipeWirePort>[],
      ),
  ];
  return PipeWireGraphSnapshot(
    playbackNodes: nodes,
    sinkInputPorts: sinkInputs,
    existingLinks: links,
  );
}

List<LinuxAudioPlaybackApp> playbackAppsFromGraph(PipeWireGraphSnapshot graph) {
  final Map<String, String> byKey = <String, String>{};
  for (final PipeWirePlaybackNode node in graph.playbackNodes) {
    byKey.putIfAbsent(node.appKey, () => node.displayName);
  }
  final List<LinuxAudioPlaybackApp> apps = <LinuxAudioPlaybackApp>[
    for (final MapEntry<String, String> entry in byKey.entries)
      LinuxAudioPlaybackApp(key: entry.key, displayName: entry.value),
  ]..sort(
    (LinuxAudioPlaybackApp a, LinuxAudioPlaybackApp b) =>
        a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
  );
  return apps;
}

({PipeWirePort? left, PipeWirePort? right}) _pickStereoPorts(
  List<PipeWirePort> ports,
) {
  if (ports.isEmpty) {
    return (left: null, right: null);
  }
  PipeWirePort? fl;
  PipeWirePort? fr;
  PipeWirePort? mono;
  for (final PipeWirePort port in ports) {
    final String ch = port.channel.toUpperCase();
    final String name = port.name.toUpperCase();
    if (ch == 'FL' || name.endsWith('_FL')) {
      fl ??= port;
    } else if (ch == 'FR' || name.endsWith('_FR')) {
      fr ??= port;
    } else if (ch == 'MONO' || name.endsWith('_MONO')) {
      mono ??= port;
    }
  }
  if (fl != null && fr != null) {
    return (left: fl, right: fr);
  }
  if (mono != null) {
    return (left: mono, right: mono);
  }
  if (ports.length == 1) {
    return (left: ports.first, right: ports.first);
  }
  return (left: ports[0], right: ports[1]);
}

/// Computes which `(outputPortId, inputPortId)` links should be added or
/// removed to route [targetAppKey] (or all non-Fluxer apps when null) into our
/// virtual screen-audio sink.
({Set<(int, int)> toAdd, Set<(int, int)> toRemove}) computeScreenAudioLinkDiff(
  PipeWireGraphSnapshot graph, {
  String? targetAppKey,
}) {
  final ({PipeWirePort? left, PipeWirePort? right}) sinkPorts =
      _pickStereoPorts(graph.sinkInputPorts);
  if (sinkPorts.left == null || sinkPorts.right == null) {
    return (toAdd: const <(int, int)>{}, toRemove: const <(int, int)>{});
  }
  final Set<int> sinkInIds = <int>{sinkPorts.left!.id, sinkPorts.right!.id};
  final Set<(int, int)> desired = <(int, int)>{};
  if (targetAppKey != kLinuxScreenAudioMutedKey) {
    for (final PipeWirePlaybackNode node in graph.playbackNodes) {
      if (targetAppKey != null && node.appKey != targetAppKey) {
        continue;
      }
      final ({PipeWirePort? left, PipeWirePort? right}) out = _pickStereoPorts(
        node.outputPorts,
      );
      if (out.left != null) {
        desired.add((out.left!.id, sinkPorts.left!.id));
      }
      if (out.right != null) {
        desired.add((out.right!.id, sinkPorts.right!.id));
      }
    }
  }
  final Set<(int, int)> currentForSink = <(int, int)>{
    for (final (int outId, int inId) in graph.existingLinks)
      if (sinkInIds.contains(inId)) (outId, inId),
  };
  return (
    toAdd: desired.difference(currentForSink),
    toRemove: currentForSink.difference(desired),
  );
}

/// Parses `LC_ALL=C pactl list source-outputs` and returns the stream IDs of
/// flutter_webrtc's `"System audio loopback"` capture stream for this app.
List<int> findLoopbackSourceOutputIds(
  String pactlOutput, {
  String? flatpakId,
  int? currentPid,
}) {
  final List<int> matches = <int>[];
  final RegExp headerPattern = RegExp(r'^Source Output #(\d+)\s*$');
  final RegExp propPattern = RegExp(r'^\s*([a-zA-Z0-9_.-]+)\s*=\s*"(.*)"\s*$');

  int? currentId;
  Map<String, String> props = <String, String>{};

  void flush() {
    final int? id = currentId;
    if (id == null) {
      return;
    }
    final String appName = props['application.name'] ?? '';
    final String mediaName = props['media.name'] ?? '';
    final String binary = props['application.process.binary'] ?? '';
    final String portalAppId = props['pipewire.access.portal.app_id'] ?? '';
    final String procPid = props['application.process.id'] ?? '';

    final bool isLoopback =
        appName == 'flutter_webrtc' && mediaName == 'System audio loopback';
    if (!isLoopback) {
      return;
    }
    if (flatpakId != null &&
        flatpakId.isNotEmpty &&
        portalAppId.isNotEmpty &&
        portalAppId != flatpakId) {
      return;
    }
    if (currentPid != null &&
        procPid.isNotEmpty &&
        procPid != '$currentPid' &&
        (flatpakId == null || flatpakId.isEmpty)) {
      return;
    }
    if (binary.isNotEmpty && binary != 'fluxer_oxygen') {
      return;
    }
    matches.add(id);
  }

  for (final String line in const LineSplitter().convert(pactlOutput)) {
    final RegExpMatch? header = headerPattern.firstMatch(line);
    if (header != null) {
      flush();
      currentId = int.tryParse(header.group(1)!);
      props = <String, String>{};
      continue;
    }
    final RegExpMatch? prop = propPattern.firstMatch(line);
    if (prop != null) {
      props[prop.group(1)!] = prop.group(2)!;
    }
  }
  flush();
  return matches;
}

/// Routes Linux screen-share audio through a private virtual PipeWire/Pulse
/// null sink that taps either all non-Fluxer playback apps (eliminating voice
/// call echo) or a single chosen playback app.
class LinuxScreenAudioRouter {
  LinuxScreenAudioRouter._();

  static final LinuxScreenAudioRouter instance = LinuxScreenAudioRouter._();

  String? preferredTargetAppKey;

  String? _sinkName;
  String? _moduleId;
  String? _targetAppKey;
  Process? _subscribeProcess;
  StreamSubscription<String>? _subscribeSub;
  Timer? _resyncTimer;
  final List<Timer> _moveRetryTimers = <Timer>[];
  bool _running = false;
  Future<void> _opQueue = Future<void>.value();

  bool get isSupported => Platform.isLinux;

  bool get isRunning => _running;

  String? get activeTargetAppKey => _running ? _targetAppKey : preferredTargetAppKey;

  String? get _flatpakId => Platform.environment['FLATPAK_ID'];

  Future<ProcessResult?> _runTool(String executable, List<String> args) async {
    try {
      return await Process.run(
        executable,
        args,
        environment: _cLocaleEnv(),
      ).timeout(_kCommandTimeout);
    } on Object catch (error) {
      talker.debug('[Voice][ScreenAudio] $executable failed: $error');
      return null;
    }
  }

  Future<List<LinuxAudioPlaybackApp>> listPlaybackApps() async {
    if (!isSupported) {
      return const <LinuxAudioPlaybackApp>[];
    }
    final ProcessResult? result = await _runTool('pw-dump', const <String>[]);
    if (result == null || result.exitCode != 0) {
      return const <LinuxAudioPlaybackApp>[];
    }
    try {
      final PipeWireGraphSnapshot graph = parsePipeWireGraph(
        result.stdout.toString(),
        flatpakId: _flatpakId,
        currentPid: pid,
      );
      return playbackAppsFromGraph(graph);
    } on Object catch (error) {
      talker.debug('[Voice][ScreenAudio] pw-dump parse failed: $error');
      return const <LinuxAudioPlaybackApp>[];
    }
  }

  Future<bool> start({String? targetAppKey}) {
    final Completer<bool> completer = Completer<bool>();
    _opQueue = _opQueue.then((_) async {
      final bool ok = await _startImpl(targetAppKey: targetAppKey);
      completer.complete(ok);
    });
    return completer.future;
  }

  Future<void> setTargetApp(String? targetAppKey) {
    preferredTargetAppKey = targetAppKey;
    return _opQueue = _opQueue.then((_) async {
      _targetAppKey = targetAppKey;
      if (_running) {
        await _syncLinks();
      }
    });
  }

  Future<void> stop() {
    return _opQueue = _opQueue.then((_) => _stopImpl());
  }

  Future<bool> _startImpl({String? targetAppKey}) async {
    if (!isSupported) {
      return false;
    }
    await _stopImpl();
    await _cleanupStaleModules();

    final String sinkName = '$_kSinkNamePrefix$pid';
    final ProcessResult? load = await _runTool('pactl', <String>[
      'load-module',
      'module-null-sink',
      'sink_name=$sinkName',
      'sink_properties=device.description=FluxerScreenAudio node.description=FluxerScreenAudio node.virtual=true priority.session=0 priority.driver=0',
      'channel_map=front-left,front-right',
    ]);
    if (load == null || load.exitCode != 0) {
      talker.warning(
        '[Voice][ScreenAudio] Failed to create echo-free virtual sink: '
        '${load?.stderr}',
      );
      return false;
    }
    final String moduleId = load.stdout.toString().trim();
    if (moduleId.isEmpty) {
      return false;
    }
    _sinkName = sinkName;
    _moduleId = moduleId;
    _targetAppKey = targetAppKey;
    _running = true;

    await _syncLinks();
    await _moveLoopbackStreams();
    _startSubscriber();
    for (final int delayMs in const <int>[80, 250, 700, 1600, 3200]) {
      _moveRetryTimers.add(
        Timer(Duration(milliseconds: delayMs), () {
          if (_running) {
            unawaited(_moveLoopbackStreams());
          }
        }),
      );
    }
    talker.info(
      '[Voice][ScreenAudio] Echo-free PipeWire router active '
      '(sink=$sinkName, target=${targetAppKey ?? "all-except-fluxer"})',
    );
    return true;
  }

  Future<void> _stopImpl() async {
    _running = false;
    _resyncTimer?.cancel();
    _resyncTimer = null;
    for (final Timer timer in _moveRetryTimers) {
      timer.cancel();
    }
    _moveRetryTimers.clear();
    final StreamSubscription<String>? sub = _subscribeSub;
    _subscribeSub = null;
    await sub?.cancel().catchError((_) {});
    final Process? proc = _subscribeProcess;
    _subscribeProcess = null;
    proc?.kill();

    final String? moduleId = _moduleId;
    _moduleId = null;
    _sinkName = null;
    if (moduleId != null && moduleId.isNotEmpty) {
      await _runTool('pactl', <String>['unload-module', moduleId]);
    }
  }

  Future<void> _cleanupStaleModules() async {
    final ProcessResult? listed = await _runTool('pactl', const <String>[
      'list',
      'short',
      'modules',
    ]);
    if (listed == null || listed.exitCode != 0) {
      return;
    }
    final String marker = 'sink_name=$_kSinkNamePrefix$pid';
    for (final String line
        in const LineSplitter().convert(listed.stdout.toString())) {
      if (!line.contains(marker)) {
        continue;
      }
      final String id = line.split(RegExp(r'\s+')).first.trim();
      if (id.isNotEmpty) {
        await _runTool('pactl', <String>['unload-module', id]);
      }
    }
  }

  void _startSubscriber() {
    unawaited(() async {
      try {
        final Process process = await Process.start(
          'pactl',
          const <String>['subscribe'],
          environment: _cLocaleEnv(),
        );
        if (!_running) {
          process.kill();
          return;
        }
        _subscribeProcess = process;
        unawaited(process.stderr.drain<void>());
        _subscribeSub = process.stdout
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .listen(_handleSubscribeLine, onError: (_) {});
      } on Object catch (error) {
        talker.debug('[Voice][ScreenAudio] pactl subscribe failed: $error');
      }
    }());
  }

  void _handleSubscribeLine(String line) {
    if (!_running) {
      return;
    }
    if (line.contains('source-output')) {
      unawaited(_moveLoopbackStreams());
    } else if (line.contains('sink-input')) {
      _resyncTimer?.cancel();
      _resyncTimer = Timer(_kResyncDebounce, () {
        if (_running) {
          unawaited(_syncLinks());
        }
      });
    }
  }

  Future<void> _syncLinks() async {
    final String? sinkName = _sinkName;
    if (!_running || sinkName == null) {
      return;
    }
    final ProcessResult? result = await _runTool('pw-dump', const <String>[]);
    if (result == null || result.exitCode != 0 || !_running) {
      return;
    }
    try {
      final PipeWireGraphSnapshot graph = parsePipeWireGraph(
        result.stdout.toString(),
        sinkName: sinkName,
        flatpakId: _flatpakId,
        currentPid: pid,
      );
      final ({Set<(int, int)> toAdd, Set<(int, int)> toRemove}) diff =
          computeScreenAudioLinkDiff(graph, targetAppKey: _targetAppKey);
      for (final (int outId, int inId) in diff.toRemove) {
        await _runTool('pw-link', <String>['-d', '$outId', '$inId']);
      }
      for (final (int outId, int inId) in diff.toAdd) {
        await _runTool('pw-link', <String>['$outId', '$inId']);
      }
    } on Object catch (error) {
      talker.debug('[Voice][ScreenAudio] Link sync failed: $error');
    }
  }

  Future<void> _moveLoopbackStreams() async {
    final String? sinkName = _sinkName;
    if (!_running || sinkName == null) {
      return;
    }
    final ProcessResult? result = await _runTool('pactl', const <String>[
      'list',
      'source-outputs',
    ]);
    if (result == null || result.exitCode != 0 || !_running) {
      return;
    }
    final List<int> ids = findLoopbackSourceOutputIds(
      result.stdout.toString(),
      flatpakId: _flatpakId,
      currentPid: pid,
    );
    for (final int id in ids) {
      await _runTool('pactl', <String>[
        'move-source-output',
        '$id',
        '$sinkName.monitor',
      ]);
    }
  }
}
