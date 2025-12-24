import 'package:flutter/material.dart';

class Logwithsocial extends StatelessWidget {
  const Logwithsocial({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [              
              Image.asset('assets/images/apple.png', height: 40, width: 40,),
              const SizedBox(width: 30),
              Image.asset('assets/images/facebook.png', height: 40, width: 40,),
              const SizedBox(width: 30),
              Image.asset('assets/images/google.png', height: 40, width: 40,),
              ],
            );
  }
}