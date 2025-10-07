import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:readmore/readmore.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          Center(
            child: badges.Badge(
              badgeContent: Text('1'),
              badgeAnimation: badges.BadgeAnimation.slide(
                animationDuration: Duration(milliseconds: 8),
              ),
              child: Icon(Icons.shopping_bag_rounded),

            ),
          ),
          SizedBox(width: 20,)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon(FontAwesomeIcons.searchengin),
            // Icon(FontAwesomeIcons.addressCard),
            // Icon(FontAwesomeIcons.angleDown),
            //  ReadMoreText(
            //   "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
            //    trimLines: 2,
            //    trimMode: TrimMode.Line,
            //    moreStyle: TextStyle(color: Colors.red),
            //    colorClickableText: Colors.teal,
            // ),
            // Center(
            //   child: badges.Badge(
            //     badgeContent: Text('1'),
            //     badgeAnimation: badges.BadgeAnimation.slide(
            //       animationDuration: Duration(milliseconds: 8),
            //     ),
            //     child: Icon(Icons.settings),
            //
            //   ),
            // ),
            // SizedBox(height: 20,),
            // AnimatedTextKit(animatedTexts: [
            //   RotateAnimatedText('Muhammad Annas', textStyle: TextStyle(fontSize: 50),),
            // ],
            //   totalRepeatCount: 10,
            // ),
            // Row(
            //   mainAxisSize: MainAxisSize.min,
            //   children: <Widget>[
            //     const SizedBox(width: 20.0, height: 100.0),
            //     const Text(
            //       'Be',
            //       style: TextStyle(fontSize: 43.0),
            //     ),
            //     const SizedBox(width: 20.0, height: 100.0),
            //     DefaultTextStyle(
            //       style: const TextStyle(
            //         fontSize: 40.0,
            //         fontFamily: 'Horizon',
            //       ),
            //       child: AnimatedTextKit(
            //         animatedTexts: [
            //           RotateAnimatedText('AWESOME'),
            //           RotateAnimatedText('OPTIMISTIC'),
            //           RotateAnimatedText('DIFFERENT'),
            //         ],
            //         onTap: () {
            //           print("Tap Event");
            //         },
            //       ),
            //     ),
            //   ],
            // )

            PinCodeTextField(
              appContext: context,
                length: 6,
              keyboardType: TextInputType.number,
              enabled: true,
              pinTheme: PinTheme(shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(10),
                selectedColor: Colors.blue,
                selectedFillColor: Colors.teal,
                inactiveColor: Colors.yellow,
                inactiveFillColor: Colors.orange,
              ),
              obscureText: true,
              obscuringCharacter: '*',
              onChanged: (value){

              },
            ),

          ],

        ),
      ),
    );
  }
}

