import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/login_page.dart';
import 'package:flutter_application_1/dto/auth_dto.dart';
import 'package:flutter_application_1/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<RegisterPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  final AuthService _authService = AuthService();

  void login() async {
    if (_formKey.currentState!.validate()) {
      //perform login action
      setState(() {
        isLoading = true;
      });
      ;
     RegisterDTO registerData = RegisterDTO(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      email: _emailController.text,
      password: _passwordController.text,
     );

      try {
        final response = await _authService.register(registerData);
        if (response["success"]) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Registeration Successful')));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login Failed: ${response["message"]}')),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
              controller: _firstNameController,
              decoration: InputDecoration(
                labelText: 'First Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Please Enter Your First Name';
                }

                return null;
              },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
              controller: _lastNameController,
              decoration: InputDecoration(
                labelText: 'Last Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Please Enter Your Last Name';
                }

                return null;
              },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Please Enter Your Phone Number';
                }
                if (value.length < 10) {
                return 'Please Enter a valid Phone Number';
                }
                if (!value.startsWith("+")) {
                return 'Please include country code';
                }
                return null;
              },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Please Enter Your Email';
                }
                if (!value.contains('@')) {
                return 'Please Enter a valid Email';
                }
                return null;
              },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Please Enter Your Password';
                }

                return null;
              },
              ),
              const SizedBox(height: 20.0),
              SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: login,
                child: const Text('Register'),
              ),
              ),
              const SizedBox(height: 16.0),
              Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already Have an account? "),
                GestureDetector(
                onTap: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Loginpage(),
                  ),
                  );
                },
                child: const Text(
                  "Login",
                  style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  ),
                ),
                ),
              ],
              ),
            
            ],
          ),
        ),
      ),
    );
  }
}
