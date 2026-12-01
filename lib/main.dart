import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ROOT WIDGET
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grade Viewing',
      theme: ThemeData(useMaterial3: true),
      home: const GradeViewingScreen(),
    );
  }
}

// MAIN SCREEN
class GradeViewingScreen extends StatelessWidget {
  const GradeViewingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Auth Copy',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        backgroundColor: const Color(0xFFF2F6FC),
        elevation: 0,
      ),

      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFD8F3F7), Color(0xFFF0F5E9), Color(0xFFFFFFFF)],
            ),
          ),

          child: SingleChildScrollView(
            child: Column(
              children: [
                // TOP ROW
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.circle_outlined, color: Colors.white),

                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.dark_mode,
                          color: Colors.deepPurpleAccent,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 45),

                // EDUCATION LOGO
                const BrandLogo(),

                const SizedBox(height: 35),

                // PAGE TITLE
                const Text(
                  'GRADE VIEWING',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 35),

                // LOGIN FIELDS
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      LoginField(
                        icon: Icons.mail_outline,
                        hint: 'Student Number',
                      ),

                      SizedBox(height: 12),

                      LoginField(icon: Icons.lock_outline, hint: 'Password'),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // FORGOT PASSWORD
                const Text(
                  'Forgot password?',
                  style: TextStyle(fontSize: 11, color: Colors.black),
                ),

                const SizedBox(height: 15),

                // ENTER BUTTON
                Container(
                  width: 142,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFF347E89),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Enter',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 55),

                // REGISTER TEXT
                const Text(
                  'HAVE AN ACCOUNT? SIGN IN',
                  style: TextStyle(fontSize: 9, color: Colors.lightBlueAccent),
                ),

                const SizedBox(height: 100),

                // FOOTER
                const Text(
                  'Need help?',
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// EDUCATION LOGO WIDGET
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star, color: Colors.amber, size: 20),
          ],
        ),

        const Icon(Icons.menu_book_rounded, size: 65, color: Color(0xFF247E83)),

        const SizedBox(height: 5),

        const Text(
          'EDUCATION',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203C42),
          ),
        ),

        const Text(
          'TAGLINE GOES HERE',
          style: TextStyle(fontSize: 7, color: Colors.black54),
        ),
      ],
    );
  }
}

// REUSABLE LOGIN FIELD
class LoginField extends StatelessWidget {
  final IconData icon;
  final String hint;

  const LoginField({super.key, required this.icon, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),

      child: Row(
        children: [
          const SizedBox(width: 12),

          Icon(icon, color: Colors.grey, size: 18),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              hint,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
