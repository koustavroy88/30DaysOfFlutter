import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                ),
                accountName: Text('Roy'), 
                accountEmail: Text('koustavroy88@gmail.com'),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/login_image.png'),
                ) 
                ), 
              ),
              ListTile(
                leading: Icon(
                  CupertinoIcons.home,
                  color: Colors.white,
                  ),
                title: Text(
                  "Home",
                  textScaler: TextScaler.linear(1.2),
                  style: TextStyle(
                    color: Colors.white,
                  ),                  
                ),
              ),

              ListTile(
                leading: Icon(
                  CupertinoIcons.profile_circled,
                  color: Colors.white,
                  ),
                title: Text(
                  "Profile",
                  textScaler: TextScaler.linear(1.2),
                  style: TextStyle(
                    color: Colors.white,
                  ),                  
                ),
              ),


              ListTile(
                leading: Icon(
                  CupertinoIcons.mail,
                  color: Colors.white,
                  ),
                title: Text(
                  "Email Me",
                  textScaler: TextScaler.linear(1.2),
                  style: TextStyle(
                    color: Colors.white,
                  ),                  
                ),
              ),

          ],
        ),
      ),
    );
  }
}