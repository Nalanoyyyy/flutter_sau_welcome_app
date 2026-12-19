// ignore_for_file: sort_child_properties_last
 
import 'package:flutter_sau_welcome_app/views/forgot_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
 
class LoginUi extends StatefulWidget {
  const LoginUi({super.key});
 
  @override
  State<LoginUi> createState() => _LoginUiState();
}
 
class _LoginUiState extends State<LoginUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 65.5,
                    left: 35,
                    right: 35,
                    bottom: 30,
                  ),
                  child: Column(
                    children: [
                      // ปุ่มย้อนกลับ -------------
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton(
                          onPressed: () {
                            // ย้อนกลับไปหน้าก่อนหน้า
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 20,
                          ),
                          style: OutlinedButton.styleFrom(
                            fixedSize: Size(
                              60.5,
                              60.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // แสดงข้อความ Welcome... to see.... -------------
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Welecome to SAU! Glad',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'to see you, Again!',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // ส่วนของการป้อน อีเมล์ และรหัสผ่าน -------------
                      TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Enter your email',
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(140, 227, 227, 227),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Enter your password',
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(140, 227, 227, 227),
                          // suffixIcon: Icon(
                          //   Icons.visibility_sharp,
                          // ),
                          suffixIcon: FaIcon(
                            FontAwesomeIcons.lock,
                            color: const Color.fromARGB(139, 116, 115, 115),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      // ส่วนของปุ่ม Forgot Password -------------
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // เปิดไป ForgotUi แบบย้อนกลับได้
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ForgotUi(),
                              ),
                            );
                          },
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      // ส่วนของปุ่ม Login -------------
                      ElevatedButton(
                        onPressed: () {},
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            55.0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 45,
                      ),
                      // แสดงข้อความ Or Login .....
                      Text(
                        'Or Login With',
                      ),
                      SizedBox(
                        height: 45,
                      ),
                      // แสดง 3 ปุ่ม Social media วางเรียงแนวนอน
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          OutlinedButton(
                            onPressed: () {},
                            child: Image.asset(
                              'assets/images/img_facebook.png',
                            ),
                            style: OutlinedButton.styleFrom(
                              fixedSize: Size(
                                MediaQuery.of(context).size.width * 0.25,
                                55.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              side: BorderSide(
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            child: Image.asset(
                              'assets/images/img_google.png',
                            ),
                            style: OutlinedButton.styleFrom(
                              fixedSize: Size(
                                MediaQuery.of(context).size.width * 0.25,
                                55.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              side: BorderSide(
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            child: Image.asset(
                              'assets/images/img_apple.png',
                            ),
                            style: OutlinedButton.styleFrom(
                              fixedSize: Size(
                                MediaQuery.of(context).size.width * 0.25,
                                55.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              side: BorderSide(
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      // ส่วนของข้อความ Don't... และปุ่ม Regis .... ------------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have and account?",
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Register Now',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 13, 210, 197),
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
        },
      ),
    );
  }
}