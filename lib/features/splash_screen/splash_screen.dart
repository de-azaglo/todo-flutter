// import 'dart:developer';

import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -75,
            left: -75,
            child: Image.asset('assets/vector.png')
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/home_icon.png'),
            
                SizedBox(height: 15),
            
                Text(
                  'Get Things Done With Todo',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                ),
                
                SizedBox(height: 30),
            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60),
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Scelerisque a enim, metus, viverra eget.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17.67
                    ),
                  ),
                ),
            
                SizedBox(height: 40),
                TextButton(
                  onPressed: () => {
                    
                    Navigator.pushReplacementNamed(context, '/home')
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(335, 40),
                    backgroundColor: Color.fromRGBO(174, 250, 246, 1),
                  ),
                  child: Text(
                    'Get Started'
                  )
                )
              ],
            )
        ],
      ),
    );
  }
}