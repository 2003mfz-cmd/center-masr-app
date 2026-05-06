import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: RegisterTeacherScreen(),
    );
  }
}

class RegisterTeacherScreen extends StatelessWidget {
  const RegisterTeacherScreen({super.key});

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
                const SizedBox(height: 30),
                
                // 1. الشعار
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'سنتر مصر',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2D4759)),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.school_outlined, size: 35, color: Color(0xFF2D4759)),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                const Text('...مرحباً بك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),

                // 2. الخانات الخاصة بالمدرس 
                _buildTextField(label: 'الاسم'), // خانة الاسم كامل
                const SizedBox(height: 15),
                
                // خانة رقم الهاتف مع لوحة مفاتيح أرقام
                _buildTextField(
                  label: 'رقم الهاتف', 
                  hint: '+20 000 0000 000', 
                  keyboardType: TextInputType.phone
                ),
                const SizedBox(height: 15),
                
                const Text('المرحلة التعليمية', style: TextStyle(color: Colors.grey)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButton<String>(
                    isExpanded: true,
                    underline: const SizedBox(),
                    hint: const Text('اختر', textAlign: TextAlign.right),
                    items: const [],
                    onChanged: (value) {},
                  ),
                ),

                const SizedBox(height: 15),
                _buildTextField(label: 'البريد الإلكتروني', hint: 'example@email.com'),
                const SizedBox(height: 15),
                _buildTextField(label: 'كلمة السر', isPassword: true),

                const SizedBox(height: 30),

                // 3. زر التالي 
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D4759),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'التالي',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('سجل الآن', style: TextStyle(color: Color(0xFF5191B0), fontWeight: FontWeight.bold)),
                    Text(' هل لديك حساب بالفعل؟ '),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label, 
    String? hint, 
    bool isPassword = false, 
    TextInputType keyboardType = TextInputType.text
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        TextField(
          textAlign: TextAlign.right,
          obscureText: isPassword,
          keyboardType: keyboardType, // عشان يفتح أرقام لو احتجنا
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF9F9F9),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }
}