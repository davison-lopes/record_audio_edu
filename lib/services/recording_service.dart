import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class RecordingService extends ChangeNotifier {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  bool _isPaused = false;
  String? _recordPath;
  int _currentDuration = 0;
  Timer? _timer;

  bool get isRecording => _isRecording;
  bool get isPaused => _isPaused;
  String? get recordPath => _recordPath;
  int get currentDuration => _currentDuration;

  // Inicializa o gravador e solicita permissões
  Future<void> initRecorder() async {
    await _recorder.openRecorder();

    var micStatus = await Permission.microphone.request();
    var storageStatus = await Permission.storage.request();

    if (micStatus != PermissionStatus.granted ||
        storageStatus != PermissionStatus.granted) {
      throw RecordingPermissionException("Permissões negadas");
    }
  }

  // Inicia gravação
  Future<void> startRecord() async {
    try {
      if (!_recorder.isRecording) {
        await initRecorder();
      }

      Directory tempDir = await Directory.systemTemp.createTemp();
      _recordPath = '${tempDir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.aac';

      await _recorder.startRecorder(
        toFile: _recordPath,
        codec: Codec.aacADTS,
      );

      _isRecording = true;
      _isPaused = false;
      _startTimer();
      notifyListeners();
    } catch (e) {
      if (kDebugMode) print("Error startRecord: $e");
    }
  }

  // Pausa gravação
  Future<void> pauseRecord() async {
    if (!_isRecording) return;

    await _recorder.pauseRecorder();
    _isPaused = true;
    _isRecording = false;
    _stopTimer();
    notifyListeners();
  }

  // Retoma gravação
  Future<void> resumeRecord() async {
    if (!_isPaused) return;

    await _recorder.resumeRecorder();
    _isPaused = false;
    _isRecording = true;
    _startTimer();
    notifyListeners();
  }

  // Para gravação
  Future<void> stopRecord() async {
    if (!_isRecording && !_isPaused) return;

    await _recorder.stopRecorder();
    _isRecording = false;
    _isPaused = false;
    _stopTimer();
    notifyListeners();
  }

  // Cancela gravação (ex: ao voltar de tela)
  Future<void> cancelRecord() async {
    if (_recorder.isRecording || _recorder.isPaused) {
      await _recorder.stopRecorder();
    }
    _isRecording = false;
    _isPaused = false;
    _recordPath = null;
    _currentDuration = 0;
    _stopTimer();
    notifyListeners();
  }

  // Zera temporizador
  void resetTimer() {
    _currentDuration = 0;
    _stopTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _currentDuration++;
      notifyListeners();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }
}

// Instância global para uso em ConsumerWidget
final recordingService =
ChangeNotifierProvider<RecordingService>((ref) => RecordingService());
