import 'package:flutter/material.dart';

class B03PageUI extends StatefulWidget {
  const B03PageUI({super.key});

  @override
  State<B03PageUI> createState() => _B03PageUIState();
}

class _B03PageUIState extends State<B03PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Center(
            child: Column(
              children: [
                Column(
                  // ถ้า Parent เป็น Column ให้เติมบรรทัดนี้เพื่อให้กล่องข้อความอยู่กลางจอ
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Create Account',
                      textAlign: TextAlign.center, // <--- 1. จัดกึ่งกลางหัวข้อ
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 35,
                        color:
                            Color(0xFF1F41BB), // (แถม) ใส่สีให้เข้มขึ้นนิดนึง
                      ),
                    ),

                    SizedBox(height: 15), // เว้นระยะห่างนิดหน่อย

                    Text(
                      'Create an account so you can explore all the existing jobs',
                      textAlign:
                          TextAlign.center, // <--- 2. จัดกึ่งกลางเนื้อหาที่ยาวๆ
                      style: TextStyle(
                        // fontWeight: FontWeight.bold, // <--- ❌ ลบอันนี้ออก เพื่อให้ตัวหนังสือไม่หนา เหมือนในรูป
                        fontSize: 16,
                        color: const Color.fromARGB(255, 58, 55,
                            55), // (แถม) เปลี่ยนสีเป็นเทาเพื่อให้ดู soft ลงเหมือนแบบ
                        height: 1.5, // (แถม) เพิ่มระยะห่างบรรทัดให้อ่านง่าย
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],

                    // --- ส่วนที่แก้ไขเพื่อทำขอบสีฟ้า ---

                    // 1. ขอบตอนปกติ (ยังไม่ได้กด)
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: Colors.blue, // 👈 ใส่สีฟ้าตรงนี้
                        width: 1.0, // ความหนาเส้นขอบ
                      ),
                    ),

                    // 2. ขอบตอนกด (โฟกัส)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: Colors
                            .blue, // 👈 ใส่สีฟ้าตรงนี้ (หรือสีฟ้าเข้มกว่าเดิมก็ได้)
                        width: 2.0, // เพิ่มความหนาตอนกดให้ดูเด่นขึ้น
                      ),
                    ),

                    // 3. ขอบพื้นฐาน (เผื่อกรณีอื่นๆ)
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),

                    // ----------------------------------

                    hintText: 'Email',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                    ),
                    contentPadding: const EdgeInsets.all(25),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true, // <--- 1. ต้องเปิดตัวนี้ก่อน ถึงจะเห็นสี
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                      // <--- (แถม) ลบเส้นขอบดำออก ให้ดูเนียนเหมือนในรูป
                    ),

                    hintText: 'Password',
                    hintStyle: TextStyle(
                      // แก้จาก helperStyle เป็น hintStyle เพื่อเปลี่ยนสีข้อความ hint
                      color: Colors.grey,
                    ),
                    contentPadding: EdgeInsets.all(25),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true, // <--- 1. ต้องเปิดตัวนี้ก่อน ถึงจะเห็นสี
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                      // <--- (แถม) ลบเส้นขอบดำออก ให้ดูเนียนเหมือนในรูป
                    ),

                    hintText: 'Confirm Password',
                    hintStyle: TextStyle(
                      // แก้จาก helperStyle เป็น hintStyle เพื่อเปลี่ยนสีข้อความ hint
                      color: Colors.grey,
                    ),
                    contentPadding: EdgeInsets.all(25),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                    'SIGN UP',
                  ),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: Color(0xFF1F41BB),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                    'Already have an account',
                  ),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: Colors.white,
                  ),
                ),
                SizedBox(
                  height: 15,
                ),

                Text(
                  'Or sign up with',
                  style: TextStyle(
                    color: Color(0xFF1F41BB),
                    fontSize: 15,
                  ),
                ),

                SizedBox(
                  height: 15,
                ),

                // --- ส่วนปุ่ม Social Media (วงกลม 3 อัน) ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 1. ปุ่มวงกลมที่ 1
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        // ❌ ลบบรรทัด shape: BoxShape.circle ออกไปเลยครับ
                        // ✅ ใส่บรรทัดนี้แทน เพื่อทำขอบมน
                        borderRadius: BorderRadius.circular(10),

                        color: Colors.grey[200], // สีพื้นหลัง
                        border: Border.all(
                          color: const Color(
                              0xFFFA8AF5), // สีขอบชมพู (ถ้าอยากได้เหมือนรูปเป๊ะๆ อาจจะต้องลบอันนี้ออก หรือเปลี่ยนเป็น Colors.transparent)
                          width: 1,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons
                              .g_mobiledata_outlined, // หรือใช้ Icons.g_translate ก็ได้ถ้าอยากได้ตัว G ชัดๆ
                          size: 30,
                        ),
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(width: 20), // เว้นระยะห่างระหว่างปุ่ม

                    // 2. ปุ่มวงกลมที่ 2
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        // ❌ ลบบรรทัด shape: BoxShape.circle ออกไปเลยครับ
                        // ✅ ใส่บรรทัดนี้แทน เพื่อทำขอบมน
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                        border: Border.all(
                          color: const Color(0xFFFA8AF5),
                          width: 1,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.facebook,
                            size: 30), // 👈 เปลี่ยนไอคอน Facebook ตรงนี้
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(width: 20), // เว้นระยะห่างระหว่างปุ่ม

                    // 3. ปุ่มวงกลมที่ 3
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        // ❌ ลบบรรทัด shape: BoxShape.circle ออกไปเลยครับ
                        // ✅ ใส่บรรทัดนี้แทน เพื่อทำขอบมน
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                        border: Border.all(
                          color: const Color(0xFFFA8AF5),
                          width: 1,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.apple,
                            size: 30), // 👈 เปลี่ยนไอคอน Apple ตรงนี้
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height:
                        20), // เว้นระยะห่างก่อนถึงบรรทัด 'Already have an Account?'
              ],
            ),
          ),
        ),
      ),
    );
  }
}
