

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:sound/screens/recording_screen.dart';
import 'package:sound/screens/viewmodels/init_screen_viewmodel.dart';


import '../utils/app_colors.dart';
import '../widgets/app_logo.dart';


final _initScreenViewModel =
    ChangeNotifierProvider<InitScreenViewModel>((ref) => InitScreenViewModel());

// ignore: must_be_immutable
class InitScreen extends HookConsumerWidget {
  const InitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var model = ref.watch(_initScreenViewModel);
    return SafeArea(
        bottom: false,
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Stack(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLogo(),
              Positioned(
                height: MediaQuery.of(context).size.height / 1.2,
                right: 0,
                left: 0,
                child: Center(
                  child: RippleAnimation(
                    repeat: true,
                    color: AppColors.primaryColorBlured,
                    minRadius: 160,
                    ripplesCount: 5,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const RecordingScreen(),
                          ),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 280,
                        width: 280,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryColorBlured,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.mic,
                          color: Colors.white,
                          size: 48,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Positioned(
              //   right: 0,
              //   left: 0,
              //   bottom: 0,
              //   child: Stack(
              //     // fit: StackFit.loose,
              //
              //     children: [
              //       Container(
              //         height: 90,
              //         width: MediaQuery.of(context).size.width,
              //         color: AppColors.lightBlack,
              //         child:  Padding(
              //           padding: EdgeInsets.all(20.0),
              //           child: Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: const [
              //               Text(
              //                 'Recordings',
              //                 style: TextStyle(
              //                   color: Colors.white,
              //                   fontSize: 20,
              //                 ),
              //               ),
              //               SizedBox(height: 10),
              //               BuildRecordCount()
              //             ],
              //           ),
              //         ),
              //       ),
              //
              //     ],
              //   ),
              // )
            ],
          ),
        ),
    );
  }
}
