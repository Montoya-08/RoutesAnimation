import 'package:flutter/material.dart';

class ThirdAnimationPage extends StatefulWidget {
  @override
  ThirdAnimationPageState createState() => ThirdAnimationPageState();
}

class ThirdAnimationPageState extends State<ThirdAnimationPage> {

  double _rotation = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animación 3")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedRotation(
              turns: _rotation,
              duration: Duration(seconds: 1),
              child: Icon(
                Icons.star,
                size: 100,
                color: const Color.fromARGB(202, 238, 255, 0),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Rotar"),
              onPressed: () {
                setState(() {
                  _rotation += 0.5;
                });
              },
            ),

            ElevatedButton(
              child: Text("Volver"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}