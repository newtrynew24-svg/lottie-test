import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> with SingleTickerProviderStateMixin {

  late final AnimationController _controller;
  bool _isDark = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  void _toggleAnimation() {
    setState(() {
      _isDark = !_isDark;
      if(_isDark) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: _toggleAnimation,
          child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
            width: 200,
            height: 112,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              color: _isDark ? Colors.grey : Colors.orangeAccent
            ),
            child: Stack(
              children: [
                AnimatedAlign(
                    alignment: _isDark ? Alignment.centerRight : Alignment.centerLeft,
                    duration: const Duration(milliseconds: 500),
                  child: Container(
                        width: 88,
                        height: 88,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(60),
                          color: _isDark ? Colors.blueGrey : Colors.orange
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ColorFiltered(
                            colorFilter: ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn
                            ),
                            child: Lottie.asset(
                              'assets/animations/light_and_dark.json',
                              controller: _controller,
                              width: 80,
                              height: 80,
                              onLoaded: (context) {
                                _controller.duration = context.duration;
                              },
                            ),
                          ),
                        ),
                  ),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}



