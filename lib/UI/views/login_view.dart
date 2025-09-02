import 'package:flutter/material.dart';
import '../../widgets/custom_textfield.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Image.asset("assets/taxi.png", height: 180),
              const SizedBox(height: 20),
              const Text(
                "QUICK RIDE",
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              const Text(
                "#1 LEADING TRANSPORT APP",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              const CustomTextField(hint: "Email", icon: Icons.email),
              const SizedBox(height: 16),
              const CustomTextField(
                  hint: "Password", icon: Icons.lock, obscure: true),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/chooseRide');
                  },
                  child: const Text("LOGIN",
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                  onPressed: () {},
                  child: const Text("Don’t have an account yet? Create an account"))
            ],
          ),
        ),
      ),
    );
  }
}
