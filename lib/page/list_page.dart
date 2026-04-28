import 'package:flutter/material.dart';
import 'package:flutter_latihan_2/page/pertemuan_Page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Pertemuan> pertemuan = [
      Pertemuan(title: 'Pertemuan 1', subtitle: 'Pengenalan Android'),
      Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button'),
      Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent'),
      Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog'),
      Pertemuan(title: 'Pertemuan 5', subtitle: 'ListView'),
      Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox'),
      Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button'),
    ];

    return ListView.builder(
      itemCount: pertemuan.length,
      itemBuilder: (context, index) {
        final data = pertemuan[index];

        return Card(
          child: ListTile(
            leading: const Icon(Icons.list),
            title: Text(data.title),
            subtitle: Text(data.subtitle),
            trailing: const Icon(Icons.chevron_right),

            /// ✅ INI YANG BIKIN BISA DIKLIK
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PertemuanPage(pertemuan: data),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;

  Pertemuan({required this.title, required this.subtitle});
}