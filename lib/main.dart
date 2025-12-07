import 'dart:async';
import 'package:cafe/feature/data/firebase_auth_repo.dart';
import 'package:cafe/feature/presentative/auth_cubit.dart';
import 'package:cafe/feature/presentative/auth_states.dart';
import 'package:cafe/feature/presentative/loading.dart';
import 'package:cafe/pages/Home_page.dart';
import 'package:cafe/pages/Login_page.dart';
import 'package:cafe/pages/Splash_screen.dart';
import 'package:cafe/pages/auth_page.dart';
import 'package:cafe/pages/register_page.dart';
import 'package:cafe/theme/dark_mode.dart';
import 'package:cafe/theme/light_mode.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'feature/presentative/cart_cubit.dart';
import 'pages/Login_page.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
  final firebaseAuthRepo = FirebaseAuthRepo();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>(create: (context) => AuthCubit(authRepo: firebaseAuthRepo)..checkAuth(),
          ),
          BlocProvider<CartCubit>(
            create: (context) => CartCubit(),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false, 
          theme: lightMode, 
          darkTheme: darkMode,

          home: BlocConsumer<AuthCubit, AuthStates>(
              builder: (context, state){
                print(state);

                if (state is SplashState){
                  return SplashScreen();
                }

                if (state is Unauthenticated){
                  return AuthPage();
                }

                if (state is Authenticated){
                  return HomePage();
                }
                else{
                  return Loading();
                }
              },
              listener: (context, state){
                if (state is AuthError){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                }
              }
          ),
    ),);
  }
}

class AutoColorChangingButtonScreen extends StatefulWidget {
  const AutoColorChangingButtonScreen({super.key});

  @override
  _AutoColorChangingButtonScreenState createState() => _AutoColorChangingButtonScreenState();
}

class _AutoColorChangingButtonScreenState extends State<AutoColorChangingButtonScreen> {
  final List<Color> _colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.purple,
    Colors.orange,
  ];

  int _currentColorIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Start the timer to change color automatically
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      _changeColorAutomatically();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _changeColorAutomatically() {
    setState(() {
      // Update the index to the next color in the list
      _currentColorIndex = (_currentColorIndex + 1) % _colors.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Automatic Color Transition'),
      ),
      body: Center(
        // Wrap the button with an AnimatedContainer to smoothly animate its properties
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500), // Duration of the smooth transition
          curve: Curves.easeInOut, // Type of curve for the animation
          // The color is updated via setState in _changeColorAutomatically
          decoration: BoxDecoration(
            color: _colors[_currentColorIndex],
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ElevatedButton(
            onPressed: () {}, // Not used for color change
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent, // Make button background transparent
              shadowColor: Colors.transparent, // Remove shadow so container color is visible
              foregroundColor: Colors.white,
              fixedSize: const Size(200, 50),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              textStyle: const TextStyle(fontSize: 18),
            ),
            child: const Text('Smooth Transition'),
          ),
        ),
      ),
    );
  }
}
