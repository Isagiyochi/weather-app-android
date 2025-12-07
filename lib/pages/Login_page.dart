import 'package:cafe/feature/presentative/auth_cubit.dart';
import 'package:cafe/feature/presentative/google_sign_in_button.dart';
import 'package:cafe/feature/presentative/my_button.dart';
import 'package:cafe/feature/presentative/my_text_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  final void Function()? togglePages;
  const LoginPage({super.key, required this.togglePages});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final pwController = TextEditingController();
  late final authCubit = context.read<AuthCubit>();

  void login() {
    final String email = emailController.text;
    final String pw = pwController.text;

    if(email.isNotEmpty && pw.isNotEmpty){
      authCubit.login(email, pw);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter the both email and password")));
    }
  }

  void openForgotPasswordBox() {
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("Forgot Password?"),
      content: MyTextFeild(
          controller: emailController,
          hintText: "Eenter Email..",
          obscureText: false,
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
        ),
        
        TextButton(onPressed: () async{
          String message = await authCubit.forgotPassword(emailController.text);
          if (message == "Password reset email sent! Check your Email Inbox") {
            Navigator.pop(context);
            emailController.clear();
          }
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        }, child: Text("Reset"),),
      ],
    ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0,),
            child: Column(
              children: [
                SizedBox(height: 150,),
                Icon(Icons.lock_open,color: Colors.brown, size: 55,),
                SizedBox(height: 15.0,),
                Text("L o g i n",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),),
                SizedBox(height: 20.0,),
                MyTextFeild(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                ),
                SizedBox(height: 20.0,),
                MyTextFeild(
                  controller: pwController,
                  hintText: "Password",
                  obscureText: true,
                ),
                SizedBox(height: 10,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(onTap:() => openForgotPasswordBox(),child: Text("Forgot Password", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),)),
                  ],
                ),
                SizedBox(height: 20,),
                MyButton(
                  onTap: login,
                  text: "Login",
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyGoogleSignInButton(
                      onTap: () async{
                        authCubit.signInWithGoogle();
                      },
                      text: "Continue with Google",
                    ),

                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an Account?",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),),

                    GestureDetector(
                      onTap: widget.togglePages,
                      child: Text("Register now",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary
                        ),),)
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
