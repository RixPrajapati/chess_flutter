
import 'package:flutter/material.dart';

class TextClassPage extends StatelessWidget {
  const TextClassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              // color: const Color(0xFF142B48),
              color: const Color.fromARGB(255, 3, 50, 89),
              child: const Text(
                'Text class',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),

            // Main Text
            Padding(
              padding: const EdgeInsets.all(16),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 22,
                    height: 1.3,
                  ),
                  children: [
                    TextSpan(
                      text: 'Hello ',
                      style: TextStyle(
                        color: Color.fromARGB(255, 226, 164, 7),
                      ),
                    ),

                    TextSpan(
                      text: 'bold',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextSpan(
                      text: ' world!\n',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),

                    TextSpan(
                      text: 'The future belongs to those\n'
                          'who prepare for it today.',
                      style: TextStyle(
                        color: Color.fromARGB(255, 226, 164, 7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
