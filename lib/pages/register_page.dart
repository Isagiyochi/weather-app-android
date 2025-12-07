import 'package:cafe/feature/presentative/auth_cubit.dart';
import 'package:cafe/feature/presentative/my_button.dart';
import 'package:cafe/feature/presentative/my_text_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? togglePages;
  const RegisterPage({super.key, required this.togglePages});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final pwController = TextEditingController();
  final confirmPwController = TextEditingController();

  void register() {
    final String name = nameController.text;
    final String email = emailController.text;
    final String pw = pwController.text;
    final String confirmPw = confirmPwController.text;
    final authCubit = context.read<AuthCubit>();

    if(email.isNotEmpty && name.isNotEmpty && pw.isNotEmpty && confirmPw.isNotEmpty) {
      if (pw == confirmPw){
        authCubit.register(name, email, pw);
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password is not match")));
      }
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please ccmplete all fields!")));
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    pwController.dispose();
    confirmPwController.dispose();
    super.dispose();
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
                Icon(Icons.person_add,color: Colors.brown, size: 50,),
                SizedBox(height: 15.0,),
                Text("R e g i s t e r",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),),
                SizedBox(height: 20.0,),
                MyTextFeild(
                  controller: nameController,
                  hintText: "name",
                  obscureText: false,
                ),
                SizedBox(height: 10.0,),
                MyTextFeild(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                ),
                SizedBox(height: 10.0,),
                MyTextFeild(
                  controller: pwController,
                  hintText: "Password",
                  obscureText: true,
                ),
                SizedBox(height: 10,),

                MyTextFeild(
                  controller: confirmPwController,
                  hintText: "Conform Password",
                  obscureText: true,
                ),
                SizedBox(height: 10,),

                MyButton(
                  onTap: register,
                  text: "Register",
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an Account?",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),),
                    GestureDetector(
                      onTap: widget.togglePages,
                    child: Text("Login now",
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
