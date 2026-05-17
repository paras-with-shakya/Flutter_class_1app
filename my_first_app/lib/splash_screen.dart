import 'package:flutter/material.dart';
import 'package:my_first_app/login_screen_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreenPage()),
        // MaterialPageRoute(builder: (context) =>  OTPScreenPage()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      color: const Color.fromARGB(255, 103, 103, 39),
      child: const Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage('assets/logo/amazon_logo.png'),
            width: 500,
          ),
          Text(
            'Onlion shopping amazon india',
            style: TextStyle(fontSize: 25, color: Colors.white),
          )
        ],
      )),
    ));
  }
}
