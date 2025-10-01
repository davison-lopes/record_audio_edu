import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:waveform_flutter/waveform_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';

import '../models/record_model.dart';
import 'all_recordings_screen.dart';

class AudioEffectsScreen extends StatefulWidget {
  const AudioEffectsScreen({super.key});

  @override
  State<AudioEffectsScreen> createState() => _AudioEffectsScreenState();
}

class _AudioEffectsScreenState extends State<AudioEffectsScreen> {
  final player = AudioPlayer();

  RecordModel? selectedAudio;
  double volume = 1.0; // amplitude
  double pitch = 1.0;  // frequência
  double timbre = 0.0; // -1.0 a 1.0
  bool isLooping = false;
  late final StreamController<Amplitude> _amplitudeController;
  late Timer _amplitudeTimer;

  @override
  void initState() {
    super.initState();
    _amplitudeController = StreamController<Amplitude>.broadcast();

    _amplitudeTimer = Timer.periodic(const Duration(milliseconds: 70), (_) {
      if (player.playing) {
        _updateWaveform();
      }
    });

    player.positionStream.listen((_) { if (mounted) setState(() {}); });
    player.playerStateStream.listen((_) { if (mounted) setState(() {}); });
  }

  @override
  void dispose() {
    _amplitudeTimer.cancel();
    _amplitudeController.close();
    player.dispose();
    super.dispose();
  }

  Future<void> _selectAudio(BuildContext context) async {
    final result = await Navigator.push<RecordModel>(
      context,
      MaterialPageRoute(builder: (_) => AllRecordingsScreen(selectMode: true)),
    );

    if (result != null) {
      setState(() {
        selectedAudio = result;
      });
      await player.setFilePath(result.path); // começa normal
    }
  }

  // Aplica efeitos com FFmpeg e retorna caminho do arquivo processado
  Future<String?> _applyAudioEffects(String inputPath, double pitchFactor, double timbre, double volume) async {
    try {
      final dir = await getTemporaryDirectory();
      final outputPath = '${dir.path}/temp_audio.mp3';

      // Base: altera pitch mantendo duração
      String filter = 'asetrate=44100*$pitchFactor,atempo=1/$pitchFactor';

      // Timbre (equalização simples)
      if (timbre > 0) {
        filter += ',equalizer=f=200:width_type=h:width=200:g=${timbre * 5}';
      } else if (timbre < 0) {
        filter += ',equalizer=f=4000:width_type=h:width=2000:g=${timbre.abs() * 5}';
      }

      // Volume
      filter += ',volume=${volume.toStringAsFixed(2)}';

      final command = '-y -i "$inputPath" -af "$filter" "$outputPath"';
      await FFmpegKit.execute(command);

      if (await File(outputPath).exists()) {
        return outputPath;
      } else {
        debugPrint("Erro: arquivo não gerado.");
        return null;
      }
    } catch (e) {
      debugPrint("Erro ao aplicar efeitos: $e");
      return null;
    }
  }

  // Atualiza efeitos via FFmpeg e toca o arquivo processado
  Future<void> _updateEffectsAndPlay() async {
    if (selectedAudio == null) return;

    final processedPath = await _applyAudioEffects(selectedAudio!.path, pitch, timbre, volume);
    if (processedPath != null) {
      await player.setFilePath(processedPath);
      player.play();
    }
  }

  void _updateWaveform() {
    final amp = ((volume * 50) + (pitch * 20) + (timbre * 20)).abs().clamp(0, 100);
    _amplitudeController.add(Amplitude(current: amp.toDouble(), max: 100));
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final position = player.position;
    final duration = player.duration ?? Duration.zero;

    return Scaffold(
      appBar: AppBar(title: const Text("Praticar Efeitos de Áudio"), backgroundColor: Theme.of(context).primaryColor,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Áudio", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Escolha um áudio gravado e brinque alterando amplitude, timbre e frequência."),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _selectAudio(context),
              child: const Text("Escolher áudio"),
            ),
            if (selectedAudio != null) ...[
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(icon: const Icon(Icons.replay_10), onPressed: () => player.seek(position - const Duration(seconds: 10))),
                  IconButton(
                    icon: Icon(player.playing ? Icons.pause : Icons.play_arrow),
                    onPressed: () {
                      if (player.playing) {
                        player.pause();  // pausa se estiver tocando
                      } else {
                        player.play();   // toca se estiver parado
                      }
                    },
                  ),
                  IconButton(icon: const Icon(Icons.stop), onPressed: () => player.stop()),
                  IconButton(icon: const Icon(Icons.forward_10), onPressed: () => player.seek(position + const Duration(seconds: 10))),
                  IconButton(
                    icon: Icon(isLooping ? Icons.repeat_one : Icons.repeat),
                    onPressed: () {
                      isLooping = !isLooping;
                      player.setLoopMode(isLooping ? LoopMode.one : LoopMode.off);
                      setState(() {});
                    },
                  ),
                ],
              ),
              SizedBox(height: 100, child: AnimatedWaveList(stream: _amplitudeController.stream)),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(_formatDuration(position)),
                Text(_formatDuration(duration)),
              ]),
              const SizedBox(height: 20),

              // Sliders que aplicam efeitos via FFmpeg
              Text("Amplitude"),
              Slider(
                value: volume,
                min: 0.0,
                max: 2.0,
                divisions: 15,
                label: volume.toStringAsFixed(2),
                onChanged: (v) {
                  setState(() => volume = v);
                  player.setVolume(volume); // muda apenas o volume
                  _updateWaveform();        // atualiza a animação
                },
              ),

              Text("Timbre"),
              Slider(
                value: timbre,
                min: -1.0,
                max: 1.0,
                divisions: 20,
                label: timbre.toStringAsFixed(2),
                onChanged: (v) {
                  setState(() => timbre = v);
                  _updateEffectsAndPlay();
                },
              ),

              Text("Frequência (Pitch)"),
              Slider(
                value: pitch,
                min: 0.5,
                max: 2.0,
                divisions: 15,
                label: pitch.toStringAsFixed(2),
                onChanged: (v) {
                  setState(() => pitch = v);
                  _updateEffectsAndPlay();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}


