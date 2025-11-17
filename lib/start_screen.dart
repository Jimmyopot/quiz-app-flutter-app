import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.switchScreen, {super.key});

  final void Function() switchScreen;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, // Center the column vertically
        children: [
          // Opacity(
          //   opacity: 0.5,
          //   child: Image.asset('assets/images/quiz-logo.png', 
          //     width: 300, height: 300
          //   ),
          // ),
          Image.asset(
            'assets/images/quiz-logo.png', 
            width: 300, 
            height: 300,
            color: Color.fromARGB(150, 255, 255, 255),
          ),
          SizedBox(height: 80), // Spacing between image and text
          Text(  
            'Welcome to the Flutter Quiz App!',
            style: GoogleFonts.lato(
              fontSize: 24,
              color: const Color.fromARGB(255, 237, 223, 252),
            ),
          ),
          SizedBox(height: 30), // Spacing between text and button
          OutlinedButton.icon(
            onPressed: () {
              switchScreen();
            }, 
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white),
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              // textStyle: TextStyle(fontSize: 18, color: Colors.white),
            ),
            label: Text("Start Quiz"),
            icon: Icon(Icons.arrow_right_alt, size: 24, color: Colors.white),
          )
        ],
      ),
    );
  }
}
