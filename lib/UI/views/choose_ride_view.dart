import 'package:flutter/material.dart';
import '../../widgets/custom_textfield.dart';

class ChooseRideView extends StatelessWidget {
  const ChooseRideView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("CHOOSE YOUR RIDE",
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Image.asset("assets/taxi.png", height: 80),
                          const SizedBox(height: 8),
                          const Text("CAR",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const Text("Started From \$4.30"),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Image.asset("assets/moto.png", height: 80),
                          const SizedBox(height: 8),
                          const Text("MOTO",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const Text("Started From \$2.50"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const CustomTextField(
                  hint: "Pick-up location", icon: Icons.location_on),
              const SizedBox(height: 16),
              const CustomTextField(
                  hint: "Destination location", icon: Icons.flag),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {},
                child: const Text("MAP SETTING",
                    style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.money, color: Colors.green),
                  const SizedBox(width: 8),
                  const Text("PAY WITH CASH",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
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
                    Navigator.pushNamed(context, '/rideSummary');
                  },
                  child: const Text("CONFIRM YOUR ORDER",
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
