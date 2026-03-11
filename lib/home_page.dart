import 'package:flutter/material.dart';
import 'animation_page.dart';
import 'second_animation_page.dart';
import 'third_animation_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pantalla Inicio"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              child: Text("Animación 1"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AnimationPage(),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Animación 2"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondAnimationPage(),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Animación 3"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThirdAnimationPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}