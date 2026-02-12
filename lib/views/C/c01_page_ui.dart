import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/C/c02_page_ui.dart'; 

class C01PageUI extends StatelessWidget {
  const C01PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // --- 1. ส่วนภาพพื้นหลัง ---
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                alignment: Alignment.topCenter, // ล็อคหัวคนไว้ขอบบน
                image: AssetImage('assets/images/c01.png'),
              ),
            ),
          ),

          // --- 2. ส่วนเนื้อหา ---
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // ⭐️ แก้ไข: ใส่ GestureDetector ให้ถูกต้อง
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const C02PageUI(), // ใส่ const ถ้าหน้าปลายทางเป็น static
                      ),
                    );
                  },
                  // ⚠️ ของเดิมลืมคำว่า child: ตรงนี้ครับ
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/images/logo01C.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // 2.2 HOPE FOR
                const Text(
                  'HOPE FOR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    letterSpacing: 2.0,
                  ),
                ),
                
                // 2.3 HUMANITY
                const Text(
                  'HUMANITY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),

                const SizedBox(height: 40),

                // 2.4 Welcome
                Text(
                  'Welcome to\nhope for humanity',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.green[900],
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}