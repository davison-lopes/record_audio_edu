import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
// import 'package:rechord/utils/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Text.rich(
        TextSpan(
          text: 'Sound',
          style: TextStyle(
            color: AppColors.primaryColorBlured,
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
          children: <TextSpan>[
            TextSpan(
              text: 'Record',
              style: TextStyle(
                color: AppColors.secondaryColor,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
