import 'package:flutter/material.dart';
import 'package:multirole_base_app/home_page.dart';
import 'package:multirole_base_app/student_screen.dart';
import 'package:multirole_base_app/teacher_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final agecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Sgin up")),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(hintText: 'Email'),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passwordcontroller,
              decoration: InputDecoration(hintText: 'Password'),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: agecontroller,
              decoration: InputDecoration(hintText: 'Age'),
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: () async {
                SharedPreferences sp = await SharedPreferences.getInstance();
                sp.setString('email', emailcontroller.text.toString());
                sp.setString('age', agecontroller.text.toString());
                // admin , student , teacher
                sp.setString('userType','student');
                sp.setBool('islogin', true);
                if(sp.getString('userType') == 'teacher'){
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TeacherScreen()));
                }else if(sp.getString('userType') == 'student'){
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StudentScreen()));
                }else{

                }
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudentScreen()),
                );

                print(sp.getString('name'));
                print(sp.getInt('age').toString());
                print(sp.get('islogin'));
                print(sp.getInt('age'));
              },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.teal,
                child: Center(child: Text("Sing up")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
