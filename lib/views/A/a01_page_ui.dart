import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/A/a02_page_ui.dart';

class A01PageUI extends StatelessWidget {
  const A01PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // --- 1. ส่วนรูปภาพสีชมพู ---
              Container(
                height: 450,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFFDA5F8),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                  child: Image.asset(
                    'assets/images/a01.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
          
              // --- 2. ส่วนเนื้อหาด้านล่าง (ข้อความ, ปุ่ม) ---
              Padding(
                padding: const EdgeInsets.all(30.0), // เว้นขอบซ้ายขวา
                child: Column(
                  children: [
                    // หัวข้อ
                    const Text(
                      'Discover Your\nOwn Dream House',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    
                    const SizedBox(height: 15),
          
                    // ข้อความเนื้อหา (Lorem Ipsum)
                    // ⚠️ (ของเดิมส่วนนี้หลุดออกไปนอกวงเล็บ ผมย้ายกลับเข้ามาให้แล้ว)
                    const Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Diam maecenas mi non sed ut odio.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
          
                    const SizedBox(height: 40),
          
                    // ปุ่มด้านล่าง (Sign in & Register)
                    // ⚠️ (ส่วนนี้ก็ย้ายกลับเข้ามาใน Column ให้แล้ว)
                    Row(
                      children: [
                        // ปุ่ม Sign in (สีชมพู)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const A02PageUI(), // ใส่ const เพิ่มประสิทธิภาพ
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFA8AF5),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Sign in',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 15), // เว้นระยะห่างระหว่างปุ่ม
          
                        // ปุ่ม Register (สีเทา)
                        Expanded(
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.grey.shade200,
                              foregroundColor: Colors.black54,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder( // เพิ่มความมนให้ปุ่ม Register ด้วย
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              'Register',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ], // ปิด children ของ Column (เนื้อหา)
                ), // ปิด Column
              ), // ปิด Padding
            ], // ปิด children ของ Column (หน้าจอหลัก)
          ),
        ), // ปิด Column
      ), // ปิด SingleChildScrollView
    ); // ปิด Scaffold
  }
}