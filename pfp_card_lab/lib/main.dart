import 'package:flutter/material.dart';

// main method
void main() {
  runApp(ProfileCardApp());
}

// App widget
class ProfileCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      home: ProfileScreen(),
    );
  }
}

// Screen widget
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Card"),
      ),
      body: Center(
        child: Card(
          elevation: 5,
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Image
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/profile.png'),
                ),

                SizedBox(height: 10),

                // Name
                Text(
                  "Psi",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Subtitle
                Text("Flutter Student"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
