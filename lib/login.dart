
import 'package:flutter/material.dart';
import 'package:login/home.dart';

class Login_Page extends StatefulWidget {
  const Login_Page({super.key});

  @override
  State<Login_Page> createState() => _Login_PageState();
}

class _Login_PageState extends State<Login_Page> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [
            Text("Login",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold
            ),
            ),
            SizedBox(height: 40),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your Email',
                border: OutlineInputBorder()
              ),
              validator: (value){
                if (value == null || value.isEmpty)
                return 'Enter your Email';
                if (!value.contains('@') || !value.contains('.'))
                return 'Enter valid Email';
                return null;
                
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your Password',
                border: OutlineInputBorder()
              ),
              validator: (value){
                if(value == null || value.isEmpty)
                return 'Enter Password';
                return null;
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(onPressed: (){
              if (_formKey.currentState!.validate()){
              Navigator.push(context, MaterialPageRoute(builder: (_) => Home_Screen()));
             } },
             child: Text("Login",
             style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold
             ),
             ),
            
            ),
            SizedBox(height: 20),
            TextButton(onPressed: (){}, child: Text("Forgot Password?"))
           ],
          ),
        ),
        ),
        
      ),
    );
  }
}