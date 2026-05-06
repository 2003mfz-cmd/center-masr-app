import 'package:flutter/material.dart';





void main() {
  runApp(const MyApp());
}





class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Teacher Login App', 
      home: const TeacherLoginScreen(), 
    );
  }
}

class TeacherLoginScreen extends StatelessWidget {
  const TeacherLoginScreen({super.key});






  static Widget _buildLoginField({required String label, String? hint, bool isPassword = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 55,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: TextField(
            textAlign: TextAlign.right,
            obscureText: isPassword,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
              border: InputBorder.none, 
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            ),
          ),
        ),
        Positioned(
          top: -12, 
          right: 20,
          child: Container(
            color: Colors.white, 
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea( 
        child: SingleChildScrollView( 
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 50),
                
                // 1. Logo and decorative line
                Center(
                  child: Column(
                    children: [
                      const Text(
                        'سنتر مصر',
                        style: TextStyle(
                          fontSize: 28, 
                          fontWeight: FontWeight.bold, 
                          color: Color(0xFF2D4759),
                        ),
                      ),
                      Container(height: 2, width: 80, color: const Color(0xFF2D4759)),
                    ],
                  ),
                ),

                const SizedBox(height: 80),

                // 2. Welcome message for the teacher
                const Text(
                  'مرحباً بك..', 
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D4759)),
                ),

                const SizedBox(height: 40),

                // 3. Login fields (Email and Password)
                _buildLoginField(label: 'البريد الإلكتروني', hint: 'example@email.com'),
                const SizedBox(height: 25),
                _buildLoginField(label: 'كلمة السر', isPassword: true),

                // 4. Forgot password link
                const SizedBox(height: 10),
                const Text(
                  'هل نسيت كلمة السر؟',
                  style: TextStyle(color: Colors.red, fontSize: 14),
                ),

                const SizedBox(height: 40),

                // 5. Login button
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D4759),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                



                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'انشاء حساب',
                        style: TextStyle(color: Color(0xFF5191B0), fontWeight: FontWeight.bold),
                      ),
                      Text(' لا تملك حساب ؟ '),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}