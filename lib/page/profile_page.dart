import 'package:flutter/material.dart';
import 'form_profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [

              // ================= HEADER (KLIK KE FORM) =================
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FormProfilePage(),
                    ),
                  );
                },
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1485518882345-15568b007407?w=400',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    alignment: const Alignment(0.0, 2.5),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://plus.unsplash.com/premium_photo-1683141084792-510897cbca07?w=400',
                      ),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // ================= NAMA =================
              const Text(
                "Siti Cahaya Tunggadewi",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.blueGrey,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Cinere, Depok",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blueAccent,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Fashion Designer",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black45,
                ),
              ),

              const SizedBox(height: 20),

              // ================= CARD =================
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Expanded(
                        child: Column(
                          children: [
                            Text("Project"),
                            Text("2429"),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text("Followers"),
                            Text("46M"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}