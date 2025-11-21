import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Profile",style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),),
          leading: BackButton(),
          actions: [
            TextButton(
              onPressed: () {
    
              },
              child: Text("Edit", style: TextStyle(color: Colors.purple,fontSize: 14,)),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                         child: Icon(Icons.person), 
                        ),
                        SizedBox(height: 12),
                        Text("John",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("john@example.com",
                            style: TextStyle(color: Colors.grey[600])),
                        SizedBox(height: 4),
                        Text("1234567890", style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  ),
                ),
            
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}