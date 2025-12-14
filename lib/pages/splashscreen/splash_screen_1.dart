import 'package:flutter/material.dart';
import 'package:week_10_firebase/pages/splashscreen/splash_screen_2.dart';
import 'dart:async';

class MySplashScreen1 extends StatefulWidget {
  const MySplashScreen1({super.key});

  @override
  State<MySplashScreen1> createState() => _MySplashScreen1State();
}

class _MySplashScreen1State extends State<MySplashScreen1> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MySplashScreen2()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),

          //membuat image bulat
          Container(
            height: 240,
            width: 240,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
              image: DecorationImage(
                image: AssetImage("assets/image/image1.jpeg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 30),

          //membuat title dengan warna hitam
          Text(
            "Welcome",
            style: TextStyle(fontSize: 32.0, color: Colors.black),
          ),

          //membuat subtitle
          const Text(
            "Forgot to bring your wallet when you are shoping ?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.0, color: Colors.grey),
          ),

          const SizedBox(height: 20),
          //membuat Button Continue
          SizedBox(
            height: 40,
            width: 200,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MySplashScreen2(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
              child: const Text(
                "Continue",
                style: TextStyle(fontSize: 16.0, color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 70),
        ],
      ),
    );
  }
}
