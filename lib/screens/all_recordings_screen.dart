import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../services/storage_service.dart';
import '../utils/app_colors.dart';
import '../widgets/build_dialog.dart';
import 'components/play_record_modal.dart';

class AllRecordingsScreen extends ConsumerStatefulWidget {
  final bool selectMode; // <-- novo
  const AllRecordingsScreen({super.key, this.selectMode = false});


  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AllRecordingsScreenState();
}

class _AllRecordingsScreenState extends ConsumerState<AllRecordingsScreen> {
  @override
  void initState() {
    ref.read(storageService).getRecordings();
    super.initState();
  }
  @override


  Widget build(BuildContext context) {
    var model = ref.watch(storageService);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: AppColors.primaryColorBlured,
        title: const Text("Sound Edu",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),),
        iconTheme: IconThemeData(
          color: Colors.white, // muda a cor do ícone de voltar
        ),
        centerTitle: true,
          bottom: const PreferredSize(
          preferredSize: Size.zero,
          child: Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text("Library", style: TextStyle(color: Colors.white, fontSize: 16, ),),
          )),

      ),
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  //if file/folder list is grabbed, then show here
                  itemCount: model.recordList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text(model.recordList[index].name,
                          style: const TextStyle(
                          color: AppColors.primaryColorBlured,
                        ),),
                        leading: const Icon(Icons.audiotrack,
                        color: AppColors.primaryColorBlured,),
                        trailing: IconButton(
                          onPressed: () async {
                            await showDialog(
                                builder: (_) => BuildDialog(
                                  deleteCallBack: () async {
                                    await model.deleteItem(
                                        model.recordList[index].path);
                                    // Navigator.pop(context);
                                  },
                                ),
                                context: context);
                          },
                          icon: const Icon(
                            Icons.more_horiz,
                            color: AppColors.primaryColorBlured,
                            size: 24,
                          ),
                        ),
                        subtitle: Text(
                          model.recordList[index].date,
                          style: const TextStyle(
                            color: AppColors.primaryColorBlured,
                          ),
                        ),
                        onTap: () {
                          if (widget.selectMode) {
                            // Se estiver escolhendo, retorna o áudio
                            Navigator.pop(context, model.recordList[index]);
                          } else {
                            // Se não, abre o player normal
                            showModalBottomSheet(
                              context: context,
                              builder: (_) => PlayRecordModal(recordModel: model.recordList[index]),
                            );
                          }
                        },
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
