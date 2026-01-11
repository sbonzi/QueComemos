import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class FacebookLoginComponent extends StatefulWidget {
  const FacebookLoginComponent({super.key});

  @override
  State<FacebookLoginComponent> createState() => _FacebookLoginComponent();
}

class _FacebookLoginComponent extends State<FacebookLoginComponent> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IconButton(
        icon: SvgPicture.asset('assets/images/auth/facebook_auth_icon.svg'),
        iconSize: 50,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FacebookLoginComponent()),
          );
        },
      ),
    );
  }
}