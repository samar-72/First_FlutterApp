import 'package:firstproject/features/Auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool IsLoad = false ;

  Future<void> _SignUp() async{
    final name            = nameController.text.trim();
    final email           = emailController.text.trim();
    final password        = passwordController.text.trim();
    final comfirmPassword = confirmPasswordController.text.trim();

    if(name.isEmpty || email.isEmpty || password.isEmpty || comfirmPassword.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Fill All Fields ")));
      return ;
    }

    if(password !=comfirmPassword)
    {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Enter Your Password Again")));
      return ;
    }
    //  setState(()=> IsLoad=true );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.pinkAccent,
            title:const Text(
                'Register' ,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    letterSpacing: 2,
                    color: Colors.white
                )
            ),
            centerTitle: true
        ),
        body: Padding(
            padding:const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                    'SignUp Screen',
                    style: TextStyle(
                      color: Colors.pink,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  decoration:const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder()
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: nameController,
                  decoration:const InputDecoration(
                      labelText: "Name",
                      border: OutlineInputBorder()
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: passwordController,
                  decoration:const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder()
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: confirmPasswordController,
                  decoration:const InputDecoration(
                      labelText: "Confirm Password",
                      border: OutlineInputBorder()
                  ),
                ),
                ElevatedButton(
                    onPressed:(){

                      String email = emailController.text.trim();
                      String pass  = passwordController.text.trim();

                      if(email=="admin" && pass=="123" )
                      {  ScaffoldMessenger.of(context).showSnackBar(
                          const  SnackBar(content: Text('Login Successful'),
                              backgroundColor:Colors.green ,
                              duration: Duration(seconds: 3))
                      );
                      Navigator.pushReplacement(context , MaterialPageRoute(builder: (context)=>  LoginScreen()));
                      }else{
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Invalid Email Or Password'),
                                backgroundColor:Colors.red ,
                                duration: Duration(seconds: 3)));
                      }
                    } ,
                    child:const Text('SignUp')),
                const SizedBox(height: 15),
              ],
            )
        )
    );
  }
}