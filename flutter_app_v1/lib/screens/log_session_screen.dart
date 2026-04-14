import 'package:flutter/material.dart';

class LogSessionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text(
          "Log Session",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

      
            Text(
              "Track your progress",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            Text(
              "Consistency is the bridge between goals and accomplishment.",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 25),

        
            Text("Current Skill Focus", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(border: InputBorder.none),
                items: [
                  DropdownMenuItem(value: "UI/UX", child: Text("UI/UX Design")),
                  DropdownMenuItem(value: "Programming", child: Text("Programming")),
                ],
                onChanged: (value) {},
              ),
            ),

            SizedBox(height: 20),

         
            Text("Study Duration", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text("1.5 Hours"),
            ),

            SizedBox(height: 20),

         
            Text("Quick Add Time", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Row(
              children: [
                timeChip("+30m"),
                SizedBox(width: 10),
                timeChip("+1h"),
                SizedBox(width: 10),
                timeChip("+2h"),
              ],
            ),

            SizedBox(height: 20),

        
            Text("Session Notes", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "What did you learn today?",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            Spacer(),

            
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text("Save Session"),
            ),
          ],
        ),
      ),
    );
  }


  Widget timeChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(text),
    );
  }
}