import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';



class AnimatedTextExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Typewriter Animation
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText('Welcome!'),
                  TypewriterAnimatedText('To Your App'),
                  TypewriterAnimatedText('Have Fun!'),
                ],
                repeatForever: true,
                pause: const Duration(milliseconds: 1000),
              ),
            ),
            SizedBox(height: 50),

            // Colorize Animation
            AnimatedTextKit(
              animatedTexts: [
                ColorizeAnimatedText(
                  'Premium Flutter App',
                  textStyle: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                  ),
                  colors: [
                    Colors.purple,
                    Colors.blue,
                    Colors.pink,
                    Colors.orange,
                  ],
                ),
              ],
              repeatForever: true,
            ),

            SizedBox(height: 50),

            AnimatedTextKit(
              animatedTexts: [
                WavyAnimatedText(
                  'Enjoy Smooth Animations!',
                  textStyle: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
              repeatForever: true,
            ),
          ],
        ),
      ),
    );
  }
}
