import 'package:flutter/material.dart';
import '../constants/colors.dart';

class MainMobile extends StatelessWidget {
  final VoidCallback? onContactButtonPressed;
  const MainMobile({super.key, this.onContactButtonPressed});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: 40,
          vertical: 30),
      height: screenHeight,
      constraints: BoxConstraints(
          minHeight: 560.0
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // avatar image
          ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                  colors: [
                    AppColors.scaffoldBg.withOpacity(0.6),
                    AppColors.scaffoldBg.withOpacity(0.6),
                  ]).createShader(bounds);
            },
            blendMode: BlendMode.srcATop,
            child: Image.asset(
              "assets/images/my_flutter_avatar.png",
              width: screenWidth,
            ),
          ),

          SizedBox(height: 30,),

          // intro message
          Text("Hi,\nI'm Abdallah Mohsen \nFlutter Developer",style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.5,
              color: AppColors.whitePrimary
          ),),

          SizedBox(height: 15,),

          //btn
          SizedBox(
            width: 190,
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
    );
  }
}
