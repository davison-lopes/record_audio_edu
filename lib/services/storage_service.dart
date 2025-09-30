import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import '../models/record_model.dart';
// import 'package:rechord/models/record_model.dart';

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import '../models/record_model.dart';

class StorageService extends ChangeNotifier {
  List<RecordModel> _recordList = [];
  List<RecordModel> get recordList => _recordList;

  // Salva o arquivo de gravação
  Future<void> saveItem(RecordModel recordModel) async {
    try {
      final Directory tempDir = await getTemporaryDirectory();
      final Directory recordingsDir = Directory('${tempDir.path}/recordings');

      if (!recordingsDir.existsSync()) {
        recordingsDir.createSync();
      }

      final File sourceFile = File(recordModel.path);
      if (!sourceFile.existsSync()) {
        log("Arquivo de origem não existe: ${recordModel.path}");
        return;
      }

      final String newFileName =
          '${recordModel.date}*${recordModel.name}.aac';
      final String newPath = '${recordingsDir.path}/$newFileName';

      await sourceFile.copy(newPath);
      await getRecordings();
    } catch (e) {
      log("Erro ao salvar gravação: $e");
    }
  }

  // Deleta um arquivo de gravação
  Future<void> deleteItem(String audioPath) async {
    try {
      final File file = File(audioPath);
      if (file.existsSync()) {
        await file.delete();
        await getRecordings();
      } else {
        log("Arquivo não existe: $audioPath");
      }
    } catch (e) {
      log("Erro ao deletar gravação: $e");
    }
  }

  // Busca todos os arquivos de gravação
  Future<void> getRecordings() async {
    try {
      final Directory tempDir = await getTemporaryDirectory();
      final Directory recordingsDir = Directory('${tempDir.path}/recordings');

      if (!recordingsDir.existsSync()) {
        _recordList = [];
        notifyListeners();
        return;
      }

      final List<RecordModel> recordings = recordingsDir
          .listSync()
          .whereType<File>()
          .map((e) {
        final String base = e.path.split('/').last;
        final parts = base.split('*');
        final date = parts[0];
        final name = parts[1].split('.').first;
        return RecordModel(path: e.path, name: name, date: date);
      })
          .toList();

      _recordList = recordings;
      notifyListeners();
    } catch (e) {
      log("Erro ao listar gravações: $e");
    }
  }
}

// Provider global
final storageService =
ChangeNotifierProvider<StorageService>((ref) => StorageService());
