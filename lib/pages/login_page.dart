import 'package:flutter/material.dart';
import 'package:flutter_catalog/utils/routes.dart';
import 'package:velocity_x/velocity_x.dart';

class LogInPage extends StatefulWidget {
  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {

  String name="";
  bool changedButton = false;
  final _formkey = GlobalKey<FormState>();

  moveToHome(BuildContext context) async{
    if (_formkey.currentState!.validate()) {
    setState(() {
      changedButton=true;
    });
    await Future.delayed(Duration(seconds: 1));
    await Navigator.pushNamed(context, MyRoutes.homeRoute);
    setState(() {
      changedButton=false;
    });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.canvasColor,
      child: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              Image.asset(
                'assets/images/login_image.png',
              fit: BoxFit.cover,
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                'Welcome $name',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: 
                const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Column(
                  children: [
                    TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter username",
                    labelText: "Username",
                  ),
                   validator: (value){
                    if (value!.isEmpty) {
                      return "Username cannot be empty";
                    }
                    return null;
                  },
                  onChanged: (value){
                    name = value;
                    setState(() {});
                  },
                  
                ),

                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    labelText: "Password",
                  ),
                  validator: (value){
                    if (value!.isEmpty) {
                      return "Password cannot be empty";
                    }
                    else if (value.length<6){
                      return "Password length should be atleast 6";
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 30,
                ),
          
                Material(
                  color: context.theme.floatingActionButtonTheme.backgroundColor,
                  borderRadius: 
                    BorderRadius.circular(changedButton? 50 : 8),
                  child: InkWell(
                  
                  borderRadius: 
                    BorderRadius.circular(changedButton? 50 : 8),
                    onTap: () => moveToHome(context),
                    splashColor: Colors.green,
                    child: AnimatedContainer(
                      duration: Duration(seconds: 1),
                      width: changedButton? 40 : 150,
                      height: 40,
                      alignment: Alignment.center,
                      
                      child: changedButton? Icon(
                        Icons.done,
                        color: Colors.white,
                        ): Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    
                    ),
                  ),
                ),
          
                ],
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}