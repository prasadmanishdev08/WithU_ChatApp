import 'package:buddu_duddu/Screens/home_screen.dart';
import 'package:flutter/material.dart';
import '../../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isAnimate = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _isAnimate = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Hearty_Welcome❤️'),
      ),
      body: Stack(
        children: [
          AnimatedPositioned(
            top: mq.height * .20,
            right: _isAnimate ? mq.width * .25 : -mq.width * 0.5,
            width: mq.width * .5,
            duration: Duration(seconds: 3),
            child: Image.asset('assets/images/login_icon.jpeg'),
          ),
          // Google Login Button
          Positioned(
            bottom: mq.height * .15,
            left: mq.width * .05,
            width: mq.width * .9,
            height: mq.height * .07,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 190, 148, 132),
                shape: const StadiumBorder(),
                elevation: 1,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },
              icon: Image.asset(
                'assets/images/google.png',
                height:
                    mq.height * .05, // Adjusted height (your .6 was too large)
              ),
              // Google Login Label
              label: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.white, fontSize: 19),
                  children: const [
                    TextSpan(text: 'Sign In with '),
                    TextSpan(
                      text: 'Google',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
