import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_awesome_app/views/D/d03_page_ui.dart';
import 'package:flutter_awesome_app/views/D/d04_page_ui.dart';

// ⚠️ เช็คบรรทัดนี้: ต้องไม่มีขีดเส้นใต้สีแดง
// ถ้ามีแดง ให้ลบแล้วพิมพ์ใหม่ว่า import 'd04 แล้วกด Enter ให้มันขึ้น Auto Complete เอง
class D02PageUI extends StatefulWidget {
  const D02PageUI({super.key});

  @override
  State<D02PageUI> createState() => _D02PageUIState();
}

class _D02PageUIState extends State<D02PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              // --- 1. Status Bar ---
              const Row(
                children: [
                  Text(
                    '9:41',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Spacer(),
                  Icon(Icons.network_cell_outlined, size: 20),
                  SizedBox(width: 10),
                  Icon(Icons.wifi_rounded, size: 20),
                  SizedBox(width: 10),
                  Icon(Icons.battery_alert_outlined, size: 20),
                ],
              ),
              const SizedBox(height: 20),

              // --- 2. ปุ่มย้อนกลับ ---
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(12),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.arrow_back_ios_new, size: 25, color: Colors.black),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 3. Welcome Text ---
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Welcome back! Glad\nto see you, Again!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 4. Email Input ---
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF7F8F9),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  hintText: 'Enter your email',
                  hintStyle: const TextStyle(color: Colors.grey),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
              const SizedBox(height: 15),

              // --- 5. Password Input ---
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF7F8F9),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  hintText: 'Enter your password',
                  hintStyle: const TextStyle(color: Colors.grey),
                  contentPadding: const EdgeInsets.all(20),
                  suffixIcon: const Icon(Icons.visibility_off, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 15),

              // --- 6. Forgot Password (จุดที่มีปัญหา) ---
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const D04PageUI(), // 👈 ลิ้งค์ไปหน้า D04
                      ),
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(0xFF6A707C),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 7. Login Button ---
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  backgroundColor: const Color(0xFF1E232C),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),

              // --- 8. Or Login with ---
              Row(
                children: [
                  Expanded(child: Container(height: 1, color: Colors.grey[300])),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('Or Login with', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(child: Container(height: 1, color: Colors.grey[300])),
                ],
              ),
              const SizedBox(height: 20),

              // --- 9. Social Buttons ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSocialButton(icon: FontAwesomeIcons.facebookF, color: const Color(0xFF1877F2)),
                  _buildSocialButton(icon: FontAwesomeIcons.google, color: Colors.red),
                  _buildSocialButton(icon: FontAwesomeIcons.apple, color: Colors.black),
                ],
              ),
              const SizedBox(height: 40),

              // --- 10. Register Link ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? ", style: TextStyle(color: Color(0xFF1E232C), fontSize: 15)),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const D03PageUI()),
                      );
                    },
                    child: const Text(
                      "Register Now",
                      style: TextStyle(color: Color(0xFF35C2C1), fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({required IconData icon, required Color color}) {
    return Container(
      width: 100,
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE8ECF4)),
      ),
      child: Center(child: FaIcon(icon, color: color, size: 26)),
    );
  }
}