

import 'package:firstproject/home_page.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});

   final TextEditingController emailController =TextEditingController();
   final TextEditingController passwordController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
            'Login',
       style:TextStyle(
           fontWeight: FontWeight.bold,
            fontSize: 30,
         letterSpacing: 2,
         color: Colors.white
        ) ,
        ),
        centerTitle: true,
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          const  Text(
                'Login Screen',
              style: TextStyle(
                color: Colors.pink,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
           const SizedBox(height: 15),
            TextField(
               controller: emailController,
               decoration: InputDecoration(
               labelText: "Email",
                border :OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                  labelText: "password",
                  border :OutlineInputBorder()
              ),
            ),
            ElevatedButton(
                onPressed:() {
                  String email = emailController.text.trim();
                  String pass = passwordController.text.trim();


                  if (email == "admin" && pass == "123") {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Login successful!'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 3),
                        ));
                        ( Navigator.pushReplacement(context,
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen())));
                  }else{

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Invalid Email Or Password')
                      ,backgroundColor: Colors.red,
                      duration: Duration(seconds: 3)));
                  }

                },
              child:const Text('Login')) ,

          ],

      )


      ),
    );
  }
}
