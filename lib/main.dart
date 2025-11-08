import 'package:flutter/material.dart';
import 'dart:math' show pi;
void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget {
   MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>  with SingleTickerProviderStateMixin{
  late AnimationController  _controller;
  late Animation<double> _animation;
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
        vsync: this,
       duration: const Duration(seconds: 2)
    );
    _animation = Tween<double>(begin: 0.0, end: 2* pi).animate(_controller);
    _controller.repeat();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder:(context,child){
              return Transform(
                alignment: Alignment.center,
                origin: const Offset(100, 100),
                transform: Matrix4.identity()..rotateX(_animation.value),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.blue, Colors.green]),
                    borderRadius: BorderRadius.circular(10),

                  ),
                ),
              );
            },

          ),
        ),
      ),
    );
  }
}

