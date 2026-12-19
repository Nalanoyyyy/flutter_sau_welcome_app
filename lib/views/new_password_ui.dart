// ignore_for_file: sort_child_properties_last
 
import 'package:flutter_sau_welcome_app/views/password_change_ui.dart';
import 'package:material_ui/material_ui.dart';
 
class NewPasswordUi extends StatefulWidget {
  const NewPasswordUi({super.key});
 
  @override
  State<NewPasswordUi> createState() => _NewPasswordUiState();
}
 
class _NewPasswordUiState extends State<NewPasswordUi> {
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
                      // ส่วนข้อความ Forgot ... และ Don't .....
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Create new password',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Your new password must be unique form those",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "previously used.",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // ส่วนป้อนอีเมล์
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'New Password',
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(140, 227, 227, 227),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Confirm Password',
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(140, 227, 227, 227),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // สว่นปุ่ม Send Code
                      ElevatedButton(
                        onPressed: () {
                          //เปิดไป PaswordChangeUi แบบย้อนกลับไม่ได้
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PasswordChangeUi(),
                            ),
                          );
                        },
                        child: Text(
                          'Reset Password',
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