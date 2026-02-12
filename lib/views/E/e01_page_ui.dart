import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/E/e02_page_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class E01PageUI extends StatelessWidget {
  const E01PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ⭐️ 1. ใช้ SingleChildScrollView ครอบไว้เพื่อให้เลื่อนหน้าจอได้ ไม่ตกขอบ
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- 1. ส่วนรูปภาพ ---
            // เปลี่ยนจาก Expanded เป็น SizedBox เพื่อกำหนดความสูงที่แน่นอน (เช่น 55% ของจอ)
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.55,
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Image.asset(
                  'assets/images/e01.jpg',
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // --- 2. ส่วนเนื้อหา ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [
                  // 2.1 หัวข้อ BERRY JUICE
                  Text(
                    'BERRY JUICE',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      shadows: [
                        const Shadow(
                          offset: Offset(3, 3),
                          blurRadius: 0,
                          color: Color(0xFFFFD54F),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 2.2 คำบรรยาย
                  const Text(
                    'A "Moments of healthy sip\nThe best vitamin for your health',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // ⭐️ เปลี่ยนจาก Spacer() เป็น SizedBox เพราะใน ScrollView ใช้ Spacer ไม่ได้
                  const SizedBox(height: 40),

                  // 2.3 ปุ่ม Explore Now
                  // 2.3 ปุ่ม Explore Now
                  Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFFCA28), // ส้มเหลือง
                          Color(0xFFFF9800), // ส้มเข้ม
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      // ⭐️ แก้ไขตรงนี้: ใส่คำสั่งเปลี่ยนหน้า
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                E02PageUI(), // 👈 ใส่ชื่อไฟล์หน้าถัดไปตรงนี้
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 20),
                          Text(
                            'Explore Now',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 50), // เว้นระยะขอบล่างสุดเผื่อไว้
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
