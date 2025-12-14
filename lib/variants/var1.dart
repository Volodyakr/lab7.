import 'package:flutter/material.dart';

class Var1 extends StatefulWidget {
  const Var1({super.key});

  @override
  State<Var1> createState() => _Var1State();
}

class _Var1State extends State<Var1> {
  double _width = 150;
  double _height = 150;
  double _radius = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Configurator: Variant 1")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            Text("Width: ${_width.toStringAsFixed(0)}"),
            Slider(
              value: _width,
              min: 50,
              max: 300,
              onChanged: (val) {
                setState(() => _width = val);
              },
            ),


            Text("Height: ${_height.toStringAsFixed(0)}"),
            Slider(
              value: _height,
              min: 50,
              max: 300,
              onChanged: (val) {
                setState(() => _height = val);
              },
            ),

            // Слайдер для радіуса
            Text("Top-right radius: ${_radius.toStringAsFixed(0)}"),
            Slider(
              value: _radius,
              min: 0,
              max: 100,
              onChanged: (val) {
                setState(() => _radius = val);
              },
            ),

            const SizedBox(height: 30),


            Container(
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(_radius),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}