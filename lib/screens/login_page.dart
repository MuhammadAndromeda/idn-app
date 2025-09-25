import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<void> _saveEmailLocally(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      await _saveEmailLocally(_emailController.text.trim());
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isObscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return(Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Hero(
                  tag: 'logo',
                  child: Image.asset('assets/images/logo.png', width: 150,),
                ),
                const SizedBox(height: 10),

                const Text('Welcome to Assalam Store', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black54)),

                const SizedBox(height: 20),

                Card(
                  elevation: 15,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const Text('Log in to your account', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Colors.black26)),

                          SizedBox(height: 10),

                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: const Icon(Icons.email),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              )
                            ),
                            keyboardType: TextInputType.emailAddress,

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!value.contains('@')) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _passwordController,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isObscure ? Icons.visibility : Icons.visibility_off,
                                ),

                                onPressed: () {
                                  setState(() {
                                    _isObscure = !_isObscure;
                                  });
                                },
                              ),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            obscureText: _isObscure,
                            validator: (value){
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFC21414),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 5,
                                shadowColor: Colors.indigoAccent,
                              ),
                              onPressed: _handleLogin,
                              child: const Text(
                                'Login', style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                )
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {}, // Kosong untuk sementara
                  child: const Text(
                    "Don't have an account? Sign Up", style: TextStyle(
                      color: Colors.black38,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                const Text('-----   Or Sign In With   ------', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black38)),

                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),

                      decoration: BoxDecoration(
                        color: Color(0xFFC21414),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 6,
                            spreadRadius: 1,
                            offset: Offset(0, 2),
                          ),
                        ]
                      ),

                      child: IconButton(
                        icon: FaIcon(FontAwesomeIcons.facebook),
                        color: Colors.white,
                        iconSize: 25,
                        onPressed: () {},
                      ),
                    ),

                    SizedBox(width: 30),

                    Container(
                      padding: const EdgeInsets.all(6),

                      decoration: BoxDecoration(
                        color: Color(0xFFC21414),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 6,
                            spreadRadius: 1,
                            offset: Offset(0, 2),
                          ),
                        ]
                      ),

                      child: IconButton(
                        icon: FaIcon(FontAwesomeIcons.google),
                        color: Colors.white,
                        iconSize: 25,
                        onPressed: () {},
                      ),
                    ),

                    SizedBox(width: 30),

                    Container(
                      padding: const EdgeInsets.all(6),

                      decoration: BoxDecoration(
                        color: Color(0xFFC21414),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 6,
                            spreadRadius: 1,
                            offset: Offset(0, 2),
                          ),
                        ]
                      ),

                      child: IconButton(
                        icon: FaIcon(FontAwesomeIcons.instagram),
                        color: Colors.white,
                        iconSize: 25,
                        onPressed: () {},
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    ));
  }
}