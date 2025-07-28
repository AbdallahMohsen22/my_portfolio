import 'package:flutter/material.dart';

import '../constants/colors.dart';

class MainDesktop extends StatelessWidget {
  final VoidCallback? onContactButtonPressed;
  const MainDesktop({super.key, this.onContactButtonPressed});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20,),
      height: screenHeight / 1.2,
      constraints: BoxConstraints(minHeight: 350),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hi,\nI'm Abdallah Mohsen \nFlutter Developer",style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  height: 1.5,
                  color: AppColors.whitePrimary
              ),),
              SizedBox(height: 15,),
              // contact btn
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    if (onContactButtonPressed != null) {
                      onContactButtonPressed!();
                    }
                  },
                  child: Text("Get in touch",style: TextStyle(color: Colors.white),),
                ),
              ),
            ],
          ),
          // avatar img
          Image.asset(
            "assets/images/my_flutter_avatar.png",
            width: screenWidth / 2,
          ),
        ],
      ),);
  }
}
