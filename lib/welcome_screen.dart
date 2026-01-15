import 'package:bal2de_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

final class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(color: AppColors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            //  SizedBox(
            //         //height: SizeConfig.height(5),
            //         child: SvgPicture.asset(
            //           Assets.icons.logoIcon,
            //           fit: BoxFit.fill,
            //         ),
            //       ),
          ],
        ),
      ),
    );
  }
}
