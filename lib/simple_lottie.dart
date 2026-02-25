import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset(
          'assets/animations/add_to_cart.json',
          width: 300,
          height: 300,
        ),
      ),
    );
  }
}

// Reverse animation


// class _AppScreenState extends State<AppScreen>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//   bool _isForward = false;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//     );
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     _controller.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Lottie.asset(
//           'assets/animations/add_to_cart.json',
//           controller: _controller,
//           width: 300,
//           height: 300,
//           onLoaded: (context) {
//             _controller.duration = context.duration;
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             _isForward = !_isForward;
//           });
//           if (_isForward) {
//             _controller.forward();
//           } else {
//             _controller.reverse();
//           }
//         },
//         child: Text(_isForward ? 'REVERSE' : 'START'),
//       ),
//     );
//   }
// }

