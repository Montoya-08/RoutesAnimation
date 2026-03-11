import 'package:flutter/material.dart';

class AnimationPage extends StatefulWidget {
  @override
  AnimationPageState createState() => AnimationPageState();
}

class AnimationPageState extends State<AnimationPage> {

  double _width = 100;
  double _height = 100;
  Color _color = const Color.fromARGB(255, 33, 243, 236);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animación 1")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedContainer(
              duration: Duration(seconds: 1),
              width: _width,
              height: _height,
              color: _color,
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Cambiar tamaño"),
              onPressed: () {
                setState(() {
                  _width = 200;
                  _height = 200;
                  _color = const Color.fromARGB(255, 78, 174, 248);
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