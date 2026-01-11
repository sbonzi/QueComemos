import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleLoginComponent extends StatelessWidget {
  const GoogleLoginComponent({super.key});

  Future<void> _signInWithGoogle(BuildContext context) async {
      GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email'],
      );
      try {
        final googleUser = await googleSignIn.signIn();
        if (googleUser != null) {
          final auth = await googleUser.authentication;
          String? idToken = auth.idToken;
          if (idToken != null) {
            // call the server with ID token
          }
        }
      } catch (error) {
        print(error);
      }
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IconButton(
        icon: SvgPicture.asset('assets/images/auth/google_auth_icon.svg'),
        iconSize: 50,
        onPressed: () async {
          await _signInWithGoogle(context);
      },
      ),
    );
  }
}