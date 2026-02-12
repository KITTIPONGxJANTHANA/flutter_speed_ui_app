import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/B/b02_page_ui.dart';

class B01PageUI extends StatelessWidget {
  const B01PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // พื้นหลังสีขาว
      body: SafeArea( // ใช้ SafeArea เพื่อหลบติ่งหน้าจอ
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                
                // --- 1. ส่วนรูปภาพ ---
                // ⚠️ อย่าลืมเอารูปใส่โฟลเดอร์ assets และเปลี่ยนชื่อตรงนี้นะครับ
                Image.asset(
                  'assets/images/b01.png', // เปลี่ยนเป็นรูปคนนั่งทำงานของคุณ
                  height: 350, // กำหนดความสูงรูป (ปรับได้)
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 30),

                // --- 2. ข้อความหัวข้อ (สีน้ำเงิน) ---
                const Text(
                  'Discover Your\nDream Job here',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F41BB), // สีน้ำเงินเข้ม (ตามแบบ)
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 20),

                // --- 3. ข้อความย่อย (สีดำ/เทา) ---
                const Text(
                  'Explore all the existing job roles based on your interest and study major',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 60),

                // --- 4. ส่วนปุ่มกด (Login & Register) ---
                Row(
                  children: [
                    // ปุ่ม Login (สีน้ำเงิน)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                           Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const B02PageUI(), // ใส่ const เพิ่มประสิทธิภาพ
                                ),
                              );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1F41BB), // สีปุ่ม
                          foregroundColor: Colors.white, // สีตัวหนังสือ
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10), // ขอบมน
                          ),
                          elevation: 5, // เงาใต้ปุ่ม
                          shadowColor: const Color(0xFF1F41BB).withOpacity(0.4),
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 20), // เว้นระยะห่างตรงกลาง

                    // ปุ่ม Register (ตัวหนังสือเปล่าๆ)
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          // ใส่โค้ดกดปุ่มตรงนี้
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.black, // สีตัวหนังสือ
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: const Text(
                          'Register',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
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