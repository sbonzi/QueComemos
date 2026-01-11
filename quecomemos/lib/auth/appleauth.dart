import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppleLoginComponent extends StatefulWidget {
  const AppleLoginComponent({super.key});

  @override
  State<AppleLoginComponent> createState() => _AppleLoginComponent();
}

class _AppleLoginComponent extends State<AppleLoginComponent> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IconButton(
        icon: SvgPicture.asset('assets/images/auth/apple_auth_icon.svg'),
        iconSize: 50,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AppleLoginComponent()),
          );
        },
      ),
    );
  }
}