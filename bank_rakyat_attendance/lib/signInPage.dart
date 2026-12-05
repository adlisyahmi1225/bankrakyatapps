import 'package:flutter/material.dart';
import 'mainPageManager.dart';
import 'mainPageNormalStaff.dart';
import 'main.dart';
import 'leaveStatusPage.dart';

class FrontPage extends StatefulWidget {
  @override
  State<FrontPage> createState() => _FrontPageState();
}

class _FrontPageState extends State<FrontPage> {
  final TextEditingController staffIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // 0 = Manager, 1 = Normal Staff
  int _selectedRole = 1;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! > 0) {
          // Swiped right
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyHomePage()),
          );
        }
      },
      child: Scaffold(
      backgroundColor: const Color.fromARGB(255, 2, 0, 128),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 0, 128),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset('assets/bank rakyat logo.JPG', height: 40),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'iLeave',
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                SizedBox(height: 40),
                Text(
                  'Welcome Back !',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                SizedBox(height: 20),

                // Role selector: Manager or Normal Staff
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => _selectedRole = 0),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _selectedRole == 0 ? Colors.orange : Colors.white,
                            foregroundColor: _selectedRole == 0 ? Colors.white : Colors.black87,
                            elevation: 0,
                          ),
                          child: const Text('Manager'),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() => _selectedRole = 1),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _selectedRole == 1 ? Colors.orange : Colors.white,
                            foregroundColor: _selectedRole == 1 ? Colors.white : Colors.black87,
                            elevation: 0,
                          ),
                          child: const Text('Employee'),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                TextField(
                  controller: staffIdController,
                  style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  decoration: const InputDecoration(
                    labelText: 'ID Access',
                    labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    filled: true,
                    fillColor: Color.fromRGBO(255, 255, 255, 0.521),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
                SizedBox(height: 25),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    filled: true,
                    fillColor: Color.fromRGBO(255, 255, 255, 0.521),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    // Set current user
                    CurrentUser.setCurrentUser(staffIdController.text);

                    // Navigate based on selected role
                    if (_selectedRole == 0) {
                      // Manager
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MainPageManager()),
                      );
                    } else {
                      // Normal Staff
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MainPage()),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 85, 0),
                    padding: EdgeInsets.symmetric(horizontal: 80, vertical: 14),
                  ),
                  child: Text(
                    'Sign In',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
    );
  }

  @override
  void dispose() {
    staffIdController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}