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
        _controller.animateTo(2/3).then((_) {
          if(_isDark) {
            _controller.repeat(min: 1/3, max: 2/3);
          }
        });
      } else {
        _controller.animateTo(1.0).then((_) {
          if(_isDark) _controller.reset();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: GestureDetector(
              onTap: _toggleAnimation,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                    Colors.black,
                    BlendMode.srcIn
                ),
                child: Lottie.asset(
                  'assets/animations/rocket.json',
                  controller: _controller,
                  width: 300,
                  height: 300,
                  onLoaded: (context) {
                    _controller.duration = context.duration;
                  },
                ),
              )
          ),
        )
    );
  }
}