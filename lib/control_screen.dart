import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ControlScreen extends StatelessWidget {
  const ControlScreen({super.key});

  Future<void> sendCommand(String command) async {
    try {
      await FirebaseDatabase.instance.ref('command').set(command);
    } catch (e) {
      debugPrint('Firebase Error: $e');
    }
  }

  Widget controlButton({
    required IconData icon,
    required String command,
  }) {
    return GestureDetector(
      onTapDown: (_) {
        sendCommand(command);
      },
      onTapUp: (_) {
        sendCommand('s');
      },
      onTapCancel: () {
        sendCommand('s');
      },
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFF16253E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              // Title
              const Text(
                'CONTROLLER',
                style: TextStyle(
                  color: Color(0xFF16253E),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 30),
              
              // Main Controller Body
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left Controls (<< and >>)
                    Row(
                      children: [
                        controlButton(
                          icon: Icons.keyboard_double_arrow_left,
                          command: 'l',
                        ),
                        const SizedBox(width: 16),
                        controlButton(
                          icon: Icons.keyboard_double_arrow_right,
                          command: 'r',
                        ),
                      ],
                    ),

                    // Center Image Display
                    Expanded(
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/images/car.jpg',
                            width: 350,
                            height: 220,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    // Right Controls (Up and Down double arrows)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        controlButton(
                          icon: Icons.keyboard_double_arrow_up,
                          command: 'f',
                        ),
                        const SizedBox(height: 16),
                        controlButton(
                          icon: Icons.keyboard_double_arrow_down,
                          command: 'b',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';

// class ControlScreen extends StatelessWidget {
//   const ControlScreen({super.key});

//   Future<void> sendCommand(String command) async {
//     try {
//       await FirebaseDatabase.instance.ref('command').set(command);
//     } catch (e) {
//       debugPrint('Firebase Error: $e');
//     }
//   }

//   Widget controlButton({
//     required IconData icon,
//     required String command,
//   }) {
//     return GestureDetector(
//       onTapDown: (_) {
//         sendCommand(command);
//       },
//       onTapUp: (_) {
//         sendCommand('s');
//       },
//       onTapCancel: () {
//         sendCommand('s');
//       },
//       child: Container(
//         width: 120,
//         height: 90,
//         decoration: BoxDecoration(
//           color: Colors.blue,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Icon(
//           icon,
//           color: Colors.white,
//           size: 45,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 controlButton(
//                   icon: Icons.arrow_upward,
//                   command: 'f',
//                 ),
//                 const SizedBox(height: 20),
//                 controlButton(
//                   icon: Icons.arrow_downward,
//                   command: 'b',
//                 ),
//               ],
//             ),

//             Expanded(
//               child: Center(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(32),
//                   child: Image.asset(
//                     'assets/images/car.jpg',
//                     width: 350,
//                     height: 220,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),

//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 controlButton(
//                   icon: Icons.arrow_forward,
//                   command: 'r',
//                 ),
//                 const SizedBox(height: 20),
//                 controlButton(
//                   icon: Icons.arrow_back,
//                   command: 'l',
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }