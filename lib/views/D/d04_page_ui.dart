import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/D/d05_page_ui.dart';
import 'package:flutter_awesome_app/views/E/e05_page_ui.dart';

// ⚠️ อย่าลืม Import หน้าปลายทางที่คุณจะไป (เช่น D05 OTP)
// import 'd05_page_ui.dart'; 

class D04PageUI extends StatefulWidget {
  const D04PageUI({super.key});

  @override
  State<D04PageUI> createState() => _D04PageUIState();
}

class _D04PageUIState extends State<D04PageUI> {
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
                  'Forgot Password?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Don\'t worry! It occurs. Please enter the email address linked with your account.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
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


              // --- 7. Login Button ---
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const D05PageUI(), // 👈 ลิ้งค์ไปหน้า D04
                      ),
                    );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  backgroundColor: const Color(0xFF1E232C),
                ),
                child: const Text(
                  'Send Code',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 70),

              // --- 8. Or Login with ---

              // --- 9. Social Buttons ---             

              // --- 10. Register Link ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Remember Password?  ", style: TextStyle(color: Color(0xFF1E232C), fontSize: 15)),
                  GestureDetector(
                    onTap: () {
                    },
                    child: const Text(
                      " Login",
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
}