import 'package:flutter/material.dart';
import 'package:mysocial/views/post_screen.dart';
import 'package:mysocial/views/profile_screen.dart';
import 'package:mysocial/views/settings_screen.dart';

class HomeScreen extends StatefulWidget {
HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int selectedIndex=-1;
    final List<Map<String,dynamic>> menuItems=
    [
 {"icon":Icons.article,
 "title":"Posts",
 'page':PostScreen(),
 },
 {
  "icon":Icons.person,
 "title":"Profile",
 'page':ProfileScreen(),
 },
 {
  "icon":Icons.settings,
 "title":"Settings",
 'page':SettingsScreen(),
 },
    ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF5F5F5),
        body:Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Hello, John!',style: TextStyle(color:Colors.black,fontSize: 18,fontWeight:FontWeight.bold),),
            ),
             SizedBox(height: 7,),
             Expanded(
               child: ListView.builder(
                shrinkWrap: true,
                itemCount:menuItems.length,
               itemBuilder: (BuildContext context, int index) { 
                final item=menuItems[index];
                return
                  GestureDetector(
                    onTap:(){
                      setState(() {
                        selectedIndex=index;
                      });
                      Navigator.push(context, MaterialPageRoute(builder:(_)=>item['page']));
                    },
                    child: Container(
                      margin:EdgeInsets.only(bottom:12),
                      padding:EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color:Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width:1,color:selectedIndex==index?Color.fromARGB(255, 129, 64, 218) :Color.fromARGB(255, 237, 235, 235)),
                        ),
                      child:Row(
                        children: [
                          CircleAvatar(
                            radius:15,
                            child:Icon(item['icon'],size:16,),
                          ),
                          SizedBox(width:15),
                          Expanded(
                            child: Text(item['title'],
                            style:TextStyle(fontSize: 14,fontWeight: FontWeight.w600)),
                          ),
                                                 
                      Icon(Icons.arrow_forward_ios,size:16),
                        ],
                      ),
                      ),
                  );
                   },
               ),
             ),
          
          ],
          ),
        ),
      ),
    );
  }
}