import 'package:flutter/material.dart';


class Textexample extends StatelessWidget {
  const Textexample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child:const Center(
          child:Text(
              'Flutter App',
            style: TextStyle(

              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              color: Colors.purpleAccent,
              letterSpacing:2,
              wordSpacing: 5,


            ),
          ) ,
        ) ,
      ),

    );
  }
}
