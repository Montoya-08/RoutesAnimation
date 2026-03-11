import 'package:flutter/material.dart';

class SecondAnimationPage extends StatefulWidget {
  @override
  SecondAnimationPageState createState() => SecondAnimationPageState();
}

class SecondAnimationPageState extends State<SecondAnimationPage> {

  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animación 2")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(seconds: 1),
              child: Text(
                "Texto animado",
                style: TextStyle(fontSize: 25),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Desaparecer"),
              onPressed: () {
                setState(() {
                  _opacity = _opacity == 1 ? 0 : 1;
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