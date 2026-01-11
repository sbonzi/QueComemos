import 'package:flutter/material.dart';
import 'login.dart';
import 'googleauth.dart';
import 'facebookauth.dart';
import 'appleauth.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.title});

  final String title;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded( child: LoginComponent()),
                Divider(),
                SizedBox(height: 20),
                Text('Or sign in with'),
                SizedBox(height: 10),
                Expanded(
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Expanded(child: Container()),
                    Expanded(
                      child: GoogleLoginComponent()
                    ),
                    Expanded(
                      child: FacebookLoginComponent()
                    ),
                    Expanded(
                      child: AppleLoginComponent()
                    ),
                    Expanded(child: Container()),
                  ],
                ),
                ),
            ]
          )
        )
      )
    );
  }
}

