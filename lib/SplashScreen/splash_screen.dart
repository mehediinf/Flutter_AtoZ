
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  void initState(){
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2)

    );

    _scaleAnimation = Tween<double>(begin: 0.5,end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInBack),
    );


    _fadeAnimation = Tween<double>(begin: 0,end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();

  }

  void dispose(){
    _controller.dispose();
    super.dispose();


  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blueGrey,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: Image.asset("assets/images/logo.webp",
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
      
              const SizedBox(height: 20),

              const Text(
                "Splash Screen",
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),
        ),
        ),
    );
  }
}



