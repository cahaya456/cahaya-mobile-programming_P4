import 'package:flutter/material.dart';
import 'package:flutter_latihan_2/data.dart';

class FormProfilePage extends StatelessWidget {
  const FormProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Detail"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Nama:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              DataGlobal.nama == "-" ? "Belum ada data" : DataGlobal.nama,
            ),

            const SizedBox(height: 20),

            const Text(
              "Summary:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              DataGlobal.summary == "-"
                  ? "Belum ada data"
                  : DataGlobal.summary,
            ),

            const SizedBox(height: 20),

            const Text(
              "Pengalaman Kerja:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              DataGlobal.pengalaman == "-"
                  ? "Belum ada data"
                  : DataGlobal.pengalaman,
            ),
          ],
        ),
      ),
    );
  }
}