
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';


class SplashScreen1 extends StatefulWidget {
  const SplashScreen1({super.key});

  @override
  State<SplashScreen1> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen1> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  void initState(){
    super.initState();

    _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 4)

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
                child: Image.asset(
                  "assets/images/logo.webp",
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,

                ),
              ),

              const SizedBox(height: 20),

              // FadeTransition(
              //   opacity: _fadeAnimation,
              //   child: const Text(
              //     "Splash Screen",
              //     style: TextStyle(
              //       fontSize: 35,
              //       color: Colors.amber,
              //       fontWeight: FontWeight.bold,
              //     ),
              //   ),
              // ),

              Shimmer.fromColors(
                baseColor: Colors.amber,
                highlightColor: Colors.white,
                child: const Text(
                  "BideshiBazar",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 10.5,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
