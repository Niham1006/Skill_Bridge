import 'package:flutter/material.dart';

class AddSkillScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.close, color: Colors.black),
        title: Text(
          "New Skill",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

        
            RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 22, color: Colors.black),
                children: [
                  TextSpan(text: "What's your next "),
                  TextSpan(
                    text: "mastery?",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Define your journey. Track progress and consistency.",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 25),

       
            TextField(
              decoration: InputDecoration(
                labelText: "Skill Name",
                hintText: "e.g. Advanced UI/UX",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),


            Text("Category", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Row(
              children: [
                categoryChip("Programming", true),
                SizedBox(width: 10),
                categoryChip("Design", false),
                SizedBox(width: 10),
                categoryChip("Language", false),
              ],
            ),

            SizedBox(height: 20),


            Text("Monthly Goal (Hours)", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text("40 Hours"),
            ),

            SizedBox(height: 20),


            Text("Start Date", style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            TextField(
              decoration: InputDecoration(
                hintText: "mm/dd/yyyy",
                filled: true,
                fillColor: Colors.white,
                suffixIcon: Icon(Icons.calendar_today),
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
              child: Text("Save Skill"),
            ),
          ],
        ),
      ),
    );
  }


  Widget categoryChip(String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.deepPurple : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}