import 'package:flutter/material.dart';
import 'package:latihankuis/screens/home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoginSuccess = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [_usernameField(), _passwordField(), _loginButton(context)],
      ),
    );
  }

  Widget _usernameField() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: TextFormField(
        enabled: true,
        controller: usernameController,
        decoration: InputDecoration(
          hintText: "Username anda",
          fillColor: Colors.red,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
        ),
      ),
    );
  }

  Widget _passwordField() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: TextFormField(
        enabled: true,
        controller: passwordController,
        obscureText: true,
        decoration: InputDecoration(
          hintText: "Password anda",
          fillColor: Colors.red,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
        ),
      ),
    );
  }

  Widget _loginButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(onPressed: () {_login();}, child: const Text('Login'), style: ElevatedButton.styleFrom(backgroundColor: Colors.yellowAccent),),
    );
  }

  void _login(){
    String text = "", username, password;
    username = usernameController.text;
    password = passwordController.text;
    if(password == '055'){
      setState(() {
        text = 'Login Success';
        isLoginSuccess = true;
      });
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context){
          return HomePage(username : username,);
        })
        );
    }else{
      setState(() {
        text = 'Login Failed';
        isLoginSuccess = false;
      });
    }

    SnackBar snackBar = SnackBar(content: Text(text),
    backgroundColor: isLoginSuccess ? Colors.green : Colors.red,);
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
