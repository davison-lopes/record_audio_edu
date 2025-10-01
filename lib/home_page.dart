import 'package:floating_action_bubble/floating_action_bubble.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'package:sound/screens/AudioTheoryScreen.dart';
import 'package:sound/screens/all_recordings_screen.dart';
import 'package:sound/screens/components/build_record_count.dart';
import 'package:sound/screens/init_screen.dart';
import 'package:sound/screens/quiz/quiz_screen.dart';

import 'package:sound/utils/app_colors.dart';




class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  Animation<double>? _animation;
  AnimationController? _animationController;

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    final curvedAnimation =
    CurvedAnimation(curve: Curves.easeInOut, parent: _animationController!);
    _animation = Tween<double>(begin: 0, end: 1).animate(curvedAnimation);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:  const InitScreen(),
        bottomNavigationBar: Container(
          height: 100,
          width: MediaQuery.of(context).size.width,
          color: AppColors.primaryColorBlured,
          child:  const Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recordings',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 5),
                BuildRecordCount()
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionBubble(
          items: <Bubble>[

            Bubble(
              title: "AudioQuiz",
              iconColor: Colors.white,
              bubbleColor: AppColors.secondaryColor,
              icon: Icons.help_outline,
              titleStyle: TextStyle(fontSize: 13, color: Colors.white),
              onPress: () {
                    Get.to(QuizScreen());


                _animationController!.reverse();

              },
            ),
            Bubble(
              title: "AudioEdu",
              iconColor: Colors.white,
              bubbleColor: AppColors.secondaryColor,
              icon: Icons.school_outlined,
              titleStyle: TextStyle(fontSize: 13, color: Colors.white),
              onPress: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>  const AudioTheoryScreen(),
                  ),
                );
                _animationController!.reverse();

              },
            ),
            Bubble(
              title: "Library",
              iconColor: Colors.white,
              bubbleColor: AppColors.secondaryColor,
              icon: Icons.library_books_rounded,
              titleStyle: const TextStyle(fontSize: 13, color: Colors.white),
              onPress: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>  const AllRecordingsScreen(),
                  ),
                );
                _animationController!.reverse();
              },
            ),



          ],
          animation: _animation!,
          onPress: () => _animationController!.isCompleted
              ? _animationController!.reverse()
              : _animationController!.forward(),
          backGroundColor: AppColors.secondaryColor,
          iconColor: Colors.white,
          iconData: Icons.menu,
        ));
  }
}
