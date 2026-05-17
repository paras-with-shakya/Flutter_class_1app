import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:my_first_app/Home_screen_page.dart';
import 'package:my_first_app/homepage.dart';

class OTPScreenPage extends StatefulWidget {
  const OTPScreenPage({super.key});

  @override
  State<OTPScreenPage> createState() => _OTPScreenPageState();
}

class _OTPScreenPageState extends State<OTPScreenPage> {
  TextEditingController otpController = TextEditingController();
  checkotp(otpData) async {
    // print(loginData);
    final dio = Dio();
    try {
      // 404
      final response = await dio.post(
        'https://nitsilchar.co.in/cinvonyosis_apiv1/login/managerlogin',
        data: otpData,
      );
      if (response.statusCode == 200) {
        print(response.data);
      }
    } on DioException catch (e) {
      var snackBar = const SnackBar(
          backgroundColor: Color.fromARGB(252, 21, 255, 0),
          content: Text(
            'Login successfully...',
          ));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      if (e.response != null) {
      } else {
        print(e.message);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // ignore: avoid_unnecessary_containers
        body: Container(
      child: Center(
          child: Column(
        children: [
          const SizedBox(
            height: 100,
          ),
          const Text(
            'OTP Verifection',
            style: TextStyle(fontSize: 40),
          ),
          // ignore: prefer_const_constructors
          SizedBox(
            height: 60,
          ),
          OtpTextField(
            textStyle: const TextStyle(fontSize: 25, color: Colors.black),
            numberOfFields: 6,
            borderColor: Colors.black,
            showFieldAsBox: false,
            borderWidth: 4.0,
            onCodeChanged: (String code) {
              //handle validation or checks here if necessary
            },
            //runs when every textfield is filled
            onSubmit: (String verificationCode) {
              otpController.text = verificationCode;
              print("onSubmit $verificationCode");
              // _handleLogin();
            },
          ),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            width: 280,
            height: 60,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 247, 221, 52),
                    textStyle: const TextStyle(fontSize: 20)),
                onPressed: () {
                  var otpData = {
                    "submit": true,
                  };
                  checkotp(otpData);
                  // print("Email: ${emailController.text}");
                  // print("Pwd: ${passwordController.text}");
                  Navigator.push(
                    context,
                    // MaterialPageRoute(builder: (context) => const MyHomePage()),
                    MaterialPageRoute(builder: (context) => const MyHomePage()),
                  );
                },
                child: const Text(
                  'Sumbit',
                  style: TextStyle(color: Colors.black),
                )),
          ),
          TextButton(
              onPressed: () {},
              child: const Text(
                'Not receied change email',
                style: TextStyle(color: Colors.black),
              ))
        ],
      )),
    ));
  }
}
