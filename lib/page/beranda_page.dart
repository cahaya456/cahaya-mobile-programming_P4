import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_latihan_2/data.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaController = TextEditingController();
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController pengalamanController = TextEditingController();

  @override
  void initState() {
    super.initState();

    /// 🔥 AMBIL DATA DARI GLOBAL SAAT HALAMAN DIBUKA
    namaController.text =
        DataGlobal.nama == "-" ? "" : DataGlobal.nama;

    summaryController.text =
        DataGlobal.summary == "-" ? "" : DataGlobal.summary;

    pengalamanController.text =
        DataGlobal.pengalaman == "-" ? "" : DataGlobal.pengalaman;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [

                /// ================= INPUT NAMA =================
                TextFormField(
                  controller: namaController,
                  decoration: const InputDecoration(
                    labelText: "Nama",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Tidak boleh kosong" : null,
                ),

                const SizedBox(height: 10),

                /// ================= INPUT SUMMARY =================
                TextFormField(
                  controller: summaryController,
                  decoration: const InputDecoration(
                    labelText: "Summary",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Tidak boleh kosong" : null,
                ),

                const SizedBox(height: 10),

                /// ================= INPUT PENGALAMAN =================
                TextFormField(
                  controller: pengalamanController,
                  decoration: const InputDecoration(
                    labelText: "Pengalaman Kerja",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Tidak boleh kosong" : null,
                ),

                const SizedBox(height: 20),

                // ================= SUBMIT =================
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      SimpleAlertDialog.show(
                        context,
                        title: AlertTitleText("Konfirmasi"),
                        content: AlertContentText("Simpan data ini?"),
                        onConfirmButtonPressed: (ctx) {

                          Navigator.pop(context);

                          /// 🔥 SIMPAN KE GLOBAL
                          DataGlobal.nama = namaController.text;
                          DataGlobal.summary = summaryController.text;
                          DataGlobal.pengalaman = pengalamanController.text;

                          CherryToast.success(
                            title: const Text("Data berhasil disimpan"),
                          ).show(context);
                        },
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        "Submit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ================= DELETE =================
                InkWell(
                  onTap: () {
                    SimpleAlertDialog.show(
                      context,
                      buttonsColor: Colors.red,
                      title: AlertTitleText("Konfirmasi"),
                      content: AlertContentText("Yakin mau hapus data?"),
                      onConfirmButtonPressed: (ctx) {

                        Navigator.pop(context);

                        /// RESET FORM
                        namaController.clear();
                        summaryController.clear();
                        pengalamanController.clear();

                        /// RESET GLOBAL
                        DataGlobal.nama = "-";
                        DataGlobal.summary = "-";
                        DataGlobal.pengalaman = "-";

                        CherryToast.success(
                          title: const Text("Data berhasil dihapus"),
                        ).show(context);
                      },
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        "Delete",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ================= SHOW DIALOG =================
                InkWell(
                  onTap: () {

                    if (namaController.text.isEmpty ||
                        summaryController.text.isEmpty ||
                        pengalamanController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Isi form dulu!"),
                        ),
                      );
                      return;
                    }

                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Data Form"),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Nama: ${namaController.text}"),
                            const SizedBox(height: 8),
                            Text("Summary: ${summaryController.text}"),
                            const SizedBox(height: 8),
                            Text("Pengalaman: ${pengalamanController.text}"),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tutup"),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        "Show Dialog",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}