import 'package:flutter/material.dart';

// ⚠️ อย่าลืม Import หน้า Login (D02) เพื่อให้ลิ้งค์กลับไปได้
import 'd02_page_ui.dart';

class D07PageUI extends StatelessWidget {
  const D07PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // จัดทุกอย่างให้อยู่กลางจอ
          children: [
            // --- 1. รูปภาพ Success (Icon สีเขียว) ---
            SizedBox(
              height: 100,
              width: 100,
              child: Image.asset(
                'assets/images/logo07D.png', // 👈 เอารูปเครื่องหมายถูกของคุณมาใส่ชื่อนี้ (หรือเปลี่ยนชื่อตรงนี้)
                fit: BoxFit.contain,
                // กรณีรันแล้ว Error เพราะยังไม่มีรูป ให้ใช้ Icon นี้แทนชั่วคราวได้ครับ:
                // errorBuilder: (context, error, stackTrace) => const Icon(
                //   Icons.check_circle,
                //   color: Colors.green,
                //   size: 100,
                // ),
              ),
            ),
            
            const SizedBox(height: 35),

            // --- 2. หัวข้อ Password Changed! ---
            const Text(
              'Password Changed!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // --- 3. คำอธิบาย ---
            const Text(
              'Your password has been changed\nsuccessfully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            // --- 4. ปุ่ม Back to Login (ลิ้งค์กลับไป D02) ---
            ElevatedButton(
              onPressed: () {
                // 👇 สั่งให้กลับไปหน้า Login (D02PageUI)
                // ใช้ pushAndRemoveUntil เพื่อล้างหน้าเก่าๆ ออก ไม่ให้กดย้อนกลับมาหน้านี้ได้อีก
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const D02PageUI()),
                  (route) => false, // ลบประวัติหน้าก่อนหน้าทั้งหมด
                );
                
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(
                  MediaQuery.of(context).size.width,
                  55,
                ),
                backgroundColor: const Color(0xFF1E232C), // สีดำ/เทาเข้ม
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Back to Login',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}