import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../models/record_model.dart';
import '../services/recording_service.dart';
import '../services/storage_service.dart';
import '../utils/app_colors.dart';
import '../utils/format_duration.dart';
import '../widgets/form_dialog.dart';

class RecordingScreen extends ConsumerStatefulWidget {
  const RecordingScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RecordingScreenState();
}

class _RecordingScreenState extends ConsumerState<RecordingScreen> {
  @override
  void initState() {
    super.initState();
    // Inicia a gravação automaticamente após 1 segundo
    Future.delayed(const Duration(seconds: 1), () {
      ref.read(recordingService).startRecord();
    });
  }

  @override
  Widget build(BuildContext context) {
    final model = ref.watch(recordingService);

    return WillPopScope(
      onWillPop: () async {
        await model.stopRecord();
        Navigator.pop(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            "Sound Record",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          iconTheme: IconThemeData(
            color: Colors.white, // muda a cor do ícone de voltar
          ),
        ),
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.scaffoldColor,
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 70),
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(200.0),
                  bottomRight: Radius.circular(200.0),
                ),
                color: AppColors.primaryColorBlured,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Image.asset("assets/image/mic.png"),
                  const SizedBox(height: 30),
                  Center(
                    child: Text(
                      formatDuration(model.currentDuration),
                      style: const TextStyle(
                        fontSize: 55,
                        fontWeight: FontWeight.bold,
                        color: AppColors.scaffoldColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Container(
                alignment: Alignment.center,
                height: 70,
                width: MediaQuery.of(context).size.width - 200,
                decoration: const BoxDecoration(
                  color: AppColors.secondaryColor,
                  borderRadius: BorderRadius.all(Radius.circular(200)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Botão de play/pause
                    IconButton(
                      onPressed: () async {
                        if (model.isRecording) {
                          await model.pauseRecord();
                        } else if (model.isPaused) {
                          await model.resumeRecord();
                        } else {
                          await model.startRecord();
                        }
                      },
                      icon: Icon(
                        model.isPaused ? Icons.play_arrow_outlined : Icons.pause,
                        color: AppColors.scaffoldColor,
                        size: 34,
                      ),
                    ),
                    const VerticalDivider(
                      color: AppColors.scaffoldColor,
                      width: 30,
                    ),
                    // Botão de stop
                    IconButton(
                      onPressed: () async {
                        if (model.isRecording || model.isPaused) {
                          await model.stopRecord();
                          model.resetTimer();

                          // Abre dialog para salvar
                          showDialog(
                            context: context,
                            builder: (_) => FormDialog(
                              saveCallBack: (name) async {
                                if (model.recordPath == null) return;

                                final String formattedDate =
                                DateFormat('yyyy-MM-dd').format(DateTime.now());

                                await ref.read(storageService).saveItem(
                                  RecordModel(
                                    path: model.recordPath!,
                                    name: name.trim(),
                                    date: formattedDate,
                                  ),
                                );

                                await ref.read(storageService).getRecordings();
                                Navigator.pop(context);
                              },
                            ),
                          );
                        }
                      },
                      icon: const Icon(
                        Icons.stop,
                        color: AppColors.scaffoldColor,
                        size: 34,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
