import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_live_waveform.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_constants.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_wav_encoder.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_waveform.dart';
import 'package:fluxer_app/features/voice/utils/audio/microphone_permission.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceMessagePreparedRecording {
  const VoiceMessagePreparedRecording({
    required this.filePath,
    required this.duration,
    required this.waveform,
  });

  final String filePath;
  final int duration;
  final String waveform;
}

enum VoiceMessageCaptureMode { pcmStream, fileWithAmplitude }

class VoiceMessageRecordingService {
  VoiceMessageRecordingService({AudioRecorder? recorder})
    : _recorder = recorder ?? AudioRecorder();

  final AudioRecorder _recorder;
  final StreamController<void> _maxDurationController =
      StreamController<void>.broadcast();
  final Uint8List _pcmRingBuffer = Uint8List(
    kVoiceMessageLivePcmWindowSamples * 2,
  );
  final Uint8List _pcmWindowSnapshot = Uint8List(
    kVoiceMessageLivePcmWindowSamples * 2,
  );
  double _lastAmplitude = 0;

  StreamSubscription<Uint8List>? _pcmSubscription;
  StreamSubscription<Amplitude>? _amplitudeSubscription;
  IOSink? _pcmSink;
  Timer? _maxDurationTimer;
  VoiceMessageCaptureMode _captureMode = VoiceMessageCaptureMode.pcmStream;
  String? _wavOutputPath;
  String? _pcmTempPath;
  int _pcmRingWriteBytes = 0;
  int _pcmTotalBytes = 0;
  int _pcmChannels = 1;
  int _pcmSampleRate = kVoiceMessageRecordingSampleRate;
  DateTime? _startedAt;
  bool _pcmWindowSnapshotDirty = true;

  Stream<void> get onMaxDurationReached => _maxDurationController.stream;

  bool get isRecording => _startedAt != null;

  bool get usesPcmCapture => _captureMode == VoiceMessageCaptureMode.pcmStream;

  int get capturedDurationMs {
    if (!isRecording) {
      return 0;
    }
    if (_captureMode == VoiceMessageCaptureMode.pcmStream) {
      final int frameCount = _pcmTotalBytes ~/ (2 * _pcmChannels);
      return frameCount * 1000 ~/ _pcmSampleRate;
    }
    return DateTime.now().difference(_startedAt!).inMilliseconds;
  }

  Uint8List get livePcmWindow {
    if (!usesPcmCapture) {
      return Uint8List(0);
    }
    if (_pcmWindowSnapshotDirty) {
      _fillOrderedPcmRingSnapshot(
        ring: _pcmRingBuffer,
        writeHeadBytes: _pcmRingWriteBytes,
        totalBytes: _pcmTotalBytes,
        into: _pcmWindowSnapshot,
      );
      _pcmWindowSnapshotDirty = false;
    }
    return _pcmWindowSnapshot;
  }

  Future<void> start({
    required int maxDurationSeconds,
    bool isMicrophoneInUse = false,
  }) async {
    if (isRecording) {
      return;
    }
    if (isMicrophoneInUse) {
      throw const VoiceMessageMicrophoneInUseException();
    }
    final SystemPermissionOutcome outcome =
        await requestMicrophonePermissionOutcome();
    if (outcome != SystemPermissionOutcome.granted) {
      talker.warning(
        '[VoiceMessageRecording] Microphone permission not granted',
      );
      throw VoiceMessageRecordingPermissionException(
        requiresSettings: outcome == SystemPermissionOutcome.requiresSettings,
      );
    }
    final Directory dir = await getTemporaryDirectory();
    final int stamp = DateTime.now().microsecondsSinceEpoch;
    _wavOutputPath = '${dir.path}/fluxer_voice_$stamp.wav';
    _pcmTempPath = '${dir.path}/fluxer_voice_pcm_$stamp.pcm';
    _resetCaptureState();
    try {
      await _startPcmStream();
      talker.debug('[VoiceMessageRecording] Using PCM stream capture');
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[VoiceMessageRecording] PCM stream unavailable, using file capture',
        error,
        stackTrace,
      );
      await _cleanupPartialStart();
      await _startFileWithAmplitude();
      talker.debug('[VoiceMessageRecording] Using file + amplitude capture');
    }
    _startedAt = DateTime.now();
    _startMaxDurationTimer(maxDurationSeconds);
  }

  Future<void> _startPcmStream() async {
    _captureMode = VoiceMessageCaptureMode.pcmStream;
    final File pcmFile = File(_pcmTempPath!);
    if (pcmFile.existsSync()) {
      pcmFile.deleteSync();
    }
    _pcmSink = pcmFile.openWrite();
    _pcmChannels = 1;
    _pcmSampleRate = kVoiceMessageRecordingSampleRate;
    await _recorder.setOnConfigChanged(_onRecorderConfigChanged);
    final Stream<Uint8List> stream = await _recorder.startStream(
      const RecordConfig(encoder: AudioEncoder.pcm16bits, numChannels: 1),
    );
    _pcmSubscription = stream.listen(
      _onPcmChunk,
      onError: (Object error, StackTrace stackTrace) {
        talker.error(
          '[VoiceMessageRecording] PCM stream error',
          error,
          stackTrace,
        );
      },
    );
  }

  Future<void> _startFileWithAmplitude() async {
    _captureMode = VoiceMessageCaptureMode.fileWithAmplitude;
    _pcmTempPath = null;
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.wav, numChannels: 1),
      path: _wavOutputPath!,
    );
    _amplitudeSubscription = _recorder
        .onAmplitudeChanged(
          const Duration(milliseconds: kVoiceMessageLiveAnalyserIntervalMs),
        )
        .listen(_onAmplitudeSample);
  }

  void _onRecorderConfigChanged(RecordConfig config) {
    if (_captureMode != VoiceMessageCaptureMode.pcmStream) {
      return;
    }
    _pcmChannels = config.numChannels > 0 ? config.numChannels : 1;
    _pcmSampleRate = config.sampleRate > 0
        ? config.sampleRate
        : kVoiceMessageRecordingSampleRate;
    talker.info(
      '[VoiceMessageRecording] Recorder negotiated '
      '$_pcmChannels ch @ $_pcmSampleRate Hz',
    );
  }

  void _onPcmChunk(Uint8List chunk) {
    if (chunk.isEmpty) {
      return;
    }
    _pcmSink?.add(chunk);
    _writePcmRing(chunk);
    _pcmWindowSnapshotDirty = true;
  }

  void _onAmplitudeSample(Amplitude amplitude) {
    _lastAmplitude = ((amplitude.current + 60) / 60).clamp(0.0, 1.0);
  }

  double get liveRmsLevel {
    if (usesPcmCapture) {
      return computeLiveRmsAmplitudeFromPcmWindow(livePcmWindow);
    }
    return (_lastAmplitude * 2.5).clamp(0.0, 1.0);
  }

  void _writePcmRing(Uint8List chunk) {
    for (int i = 0; i < chunk.length; i++) {
      _pcmRingBuffer[_pcmRingWriteBytes] = chunk[i];
      _pcmRingWriteBytes = (_pcmRingWriteBytes + 1) % _pcmRingBuffer.length;
    }
    _pcmTotalBytes += chunk.length;
  }

  void _startMaxDurationTimer(int maxDurationSeconds) {
    _maxDurationTimer?.cancel();
    _maxDurationTimer = Timer(Duration(seconds: maxDurationSeconds), () {
      if (!isRecording) {
        return;
      }
      talker.info('[VoiceMessageRecording] Max duration reached');
      if (!_maxDurationController.isClosed) {
        _maxDurationController.add(null);
      }
    });
  }

  Future<VoiceMessagePreparedRecording?> stop() async {
    if (!isRecording) {
      return null;
    }
    _maxDurationTimer?.cancel();
    _maxDurationTimer = null;
    await _pcmSubscription?.cancel();
    _pcmSubscription = null;
    await _amplitudeSubscription?.cancel();
    _amplitudeSubscription = null;
    await _pcmSink?.flush();
    await _pcmSink?.close();
    _pcmSink = null;
    final String? wavPath = await _recorder.stop();
    _startedAt = null;
    final String? outputPath = _wavOutputPath;
    if (outputPath == null || outputPath.isEmpty) {
      talker.error('[VoiceMessageRecording] stop() with no output path');
      await _deleteTempFiles();
      return null;
    }
    final String? sourcePath = _resolveSourcePathAfterStop(
      wavPath: wavPath ?? outputPath,
    );
    _wavOutputPath = null;
    if (sourcePath == null) {
      await _deleteTempFiles();
      return null;
    }
    final VoiceWaveformResult? waveform = await _processRecordingInBackground(
      sourcePath: sourcePath,
      outputPath: outputPath,
      isPcmStream: _captureMode == VoiceMessageCaptureMode.pcmStream,
      pcmChannels: _pcmChannels,
      pcmSampleRate: _pcmSampleRate,
    );
    await _deleteTempFiles();
    if (waveform == null) {
      return null;
    }
    return VoiceMessagePreparedRecording(
      filePath: outputPath,
      duration: waveform.duration,
      waveform: waveform.waveform,
    );
  }

  String? _resolveSourcePathAfterStop({required String wavPath}) {
    if (_captureMode == VoiceMessageCaptureMode.fileWithAmplitude) {
      if (!File(wavPath).existsSync()) {
        talker.error(
          '[VoiceMessageRecording] WAV missing after file capture: $wavPath',
        );
        return null;
      }
      return wavPath;
    }
    final String? pcmPath = _pcmTempPath;
    if (pcmPath == null) {
      talker.error('[VoiceMessageRecording] stop() with no PCM temp file');
      return null;
    }
    final File pcmFile = File(pcmPath);
    if (!pcmFile.existsSync()) {
      talker.error('[VoiceMessageRecording] PCM temp file missing: $pcmPath');
      return null;
    }
    if (pcmFile.lengthSync() < 2) {
      talker.error('[VoiceMessageRecording] stop() with no PCM data captured');
      return null;
    }
    return pcmPath;
  }

  static Future<VoiceWaveformResult?> _processRecordingInBackground({
    required String sourcePath,
    required String outputPath,
    required bool isPcmStream,
    required int pcmChannels,
    required int pcmSampleRate,
  }) {
    return Isolate.run<VoiceWaveformResult?>(
      () => processRecordingFile(
        sourcePath: sourcePath,
        outputPath: outputPath,
        isPcmStream: isPcmStream,
        pcmChannels: pcmChannels,
        pcmSampleRate: pcmSampleRate,
      ),
    );
  }

  @visibleForTesting
  static VoiceWaveformResult? processRecordingFile({
    required String sourcePath,
    required String outputPath,
    required bool isPcmStream,
    int pcmChannels = 1,
    int pcmSampleRate = kVoiceMessageRecordingSampleRate,
  }) {
    final Uint8List bytes = File(sourcePath).readAsBytesSync();
    if (!isPcmStream) {
      final VoiceMessagePcmSlice? pcm = decodeWavMonoPcm(bytes);
      return pcm == null ? null : computeVoiceWaveformFromPcm(pcm);
    }
    final VoiceMessagePcmSlice? pcm = pcmBytesToSlice(
      bytes,
      channels: pcmChannels,
      sampleRate: pcmSampleRate,
    );
    if (pcm == null) {
      return null;
    }
    final Uint8List wavBytes = encodePcmSliceToWav(
      samples: pcm.samples,
      sampleRate: pcm.sampleRate,
    );
    File(outputPath).writeAsBytesSync(wavBytes, flush: true);
    return computeVoiceWaveformFromPcm(pcm);
  }

  Future<void> discard() async {
    _maxDurationTimer?.cancel();
    _maxDurationTimer = null;
    await _pcmSubscription?.cancel();
    _pcmSubscription = null;
    await _amplitudeSubscription?.cancel();
    _amplitudeSubscription = null;
    await _pcmSink?.flush();
    await _pcmSink?.close();
    _pcmSink = null;
    if (isRecording) {
      await _recorder.stop();
    }
    _startedAt = null;
    final String? wavPath = _wavOutputPath;
    _wavOutputPath = null;
    await _deleteTempFiles();
    if (wavPath != null && wavPath.isNotEmpty) {
      final File file = File(wavPath);
      if (file.existsSync()) {
        await file.delete();
      }
    }
    _resetCaptureState();
  }

  Future<void> dispose() async {
    await discard();
    await _maxDurationController.close();
    await _recorder.dispose();
  }

  Future<void> _cleanupPartialStart() async {
    await _pcmSubscription?.cancel();
    _pcmSubscription = null;
    await _amplitudeSubscription?.cancel();
    _amplitudeSubscription = null;
    await _pcmSink?.close();
    _pcmSink = null;
    if (await _recorder.isRecording()) {
      await _recorder.stop();
    }
    await _deleteTempFiles();
    _resetCaptureState();
  }

  void _resetCaptureState() {
    _pcmRingWriteBytes = 0;
    _pcmTotalBytes = 0;
    _pcmWindowSnapshotDirty = true;
    _lastAmplitude = 0;
  }

  Future<void> _deleteTempFiles() async {
    final String? pcmPath = _pcmTempPath;
    _pcmTempPath = null;
    if (pcmPath != null && pcmPath.isNotEmpty) {
      final File file = File(pcmPath);
      if (file.existsSync()) {
        await file.delete();
      }
    }
  }

  @visibleForTesting
  static VoiceMessagePcmSlice? pcmBytesToSlice(
    Uint8List pcmBytes, {
    int channels = 1,
    int sampleRate = kVoiceMessageRecordingSampleRate,
  }) {
    final int frameCount = pcmBytes.length ~/ (2 * channels);
    if (frameCount == 0) {
      return null;
    }
    final Float32List samples = Float32List(frameCount);
    final ByteData data = ByteData.sublistView(pcmBytes);
    for (int frame = 0; frame < frameCount; frame++) {
      double sum = 0;
      for (int c = 0; c < channels; c++) {
        final int intSample = data.getInt16(
          (frame * channels + c) * 2,
          Endian.little,
        );
        sum += intSample < 0 ? intSample / 0x8000 : intSample / 0x7fff;
      }
      samples[frame] = sum / channels;
    }
    return VoiceMessagePcmSlice(
      samples: samples,
      sampleRate: sampleRate,
      durationSeconds: frameCount / sampleRate,
    );
  }

  @visibleForTesting
  static void fillOrderedPcmRingSnapshot({
    required Uint8List ring,
    required int writeHeadBytes,
    required int totalBytes,
    required Uint8List into,
  }) {
    _fillOrderedPcmRingSnapshot(
      ring: ring,
      writeHeadBytes: writeHeadBytes,
      totalBytes: totalBytes,
      into: into,
    );
  }

  static void _fillOrderedPcmRingSnapshot({
    required Uint8List ring,
    required int writeHeadBytes,
    required int totalBytes,
    required Uint8List into,
  }) {
    final int capacity = ring.length;
    final int copyLength = totalBytes < capacity ? totalBytes : capacity;
    if (copyLength == 0) {
      return;
    }
    if (totalBytes <= capacity) {
      into.setRange(0, copyLength, ring, 0);
      if (copyLength < into.length) {
        into.fillRange(copyLength, into.length, 0);
      }
      return;
    }
    final int tailLength = capacity - writeHeadBytes;
    into
      ..setRange(0, tailLength, ring, writeHeadBytes)
      ..setRange(tailLength, capacity, ring, 0);
  }
}

class VoiceMessageRecordingPermissionException implements Exception {
  const VoiceMessageRecordingPermissionException({
    this.requiresSettings = false,
  });

  final bool requiresSettings;
}

class VoiceMessageMicrophoneInUseException implements Exception {
  const VoiceMessageMicrophoneInUseException();
}
