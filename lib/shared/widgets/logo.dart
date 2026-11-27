import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/mica_logo.png',
          width: 120,
          height: 120,
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}
