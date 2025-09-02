import 'package:flutter/material.dart';

class RideSummaryView extends StatelessWidget {
  const RideSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("YOUR RIDE",
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 20),
              Image.asset("assets/map.png", height: 200, fit: BoxFit.cover),
              const SizedBox(height: 20),
              Row(
                children: const [
                  Icon(Icons.home, color: Colors.orange),
                  SizedBox(width: 8),
                  Text("From: Home Sweet Home"),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Icon(Icons.store, color: Colors.orange),
                  SizedBox(width: 8),
                  Text("To: Starlight Department Store"),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Travel Time: 15 minutes"),
                  Text("Price: \$12.36"),
                ],
              ),
              const SizedBox(height: 24),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Note to Driver",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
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
                  onPressed: () {},
                  child: const Text("ORDER YOUR RIDE",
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
