import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            
            Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.deepPurple,
                ),
                SizedBox(width: 8),
                Text(
                  "SkillBridge",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )
              ],
            ),

            SizedBox(height: 30),

            
            Text(
              "Welcome Back",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            Text(
              "Build skills. Track progress. Stay consistent.",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            
            TextField(
              decoration: InputDecoration(
                hintText: "name@example.com",
                labelText: "Email Address",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 15),

            
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: "********",
                labelText: "Password",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 10),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Forgot password?",
                style: TextStyle(color: Colors.deepPurple),
              ),
            ),

            SizedBox(height: 20),

            
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text("Login"),
            ),

            SizedBox(height: 20),

            
            Center(child: Text("OR")),

            SizedBox(height: 20),

            
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Continue with Google"),
            ),

            SizedBox(height: 20),

            
            Center(
              child: Text.rich(
                TextSpan(
                  text: "Don't have an account? ",
                  children: [
                    TextSpan(
                      text: "Create account",
                      style: TextStyle(color: Colors.deepPurple),
                    )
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