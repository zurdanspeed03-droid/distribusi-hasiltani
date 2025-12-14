import 'package:flutter/material.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_indicator.dart';

class AddProdukScreen extends StatefulWidget {
  @override
  State<AddProdukScreen> createState() => _AddProdukScreenState();
}

class _AddProdukScreenState extends State<AddProdukScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController namaController = TextEditingController();
  TextEditingController hargaController = TextEditingController();
  TextEditingController stokController = TextEditingController();
  bool _loading = false;

  void submit() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    Future.delayed(Duration(seconds: 1), () {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Produk berhasil ditambahkan")));
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _loading
            ? LoadingIndicator(text: "Sedang menyimpan...")
            : Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                        controller: namaController, label: "Nama Produk"),
                    SizedBox(height: 10),
                    CustomTextField(
                        controller: hargaController, label: "Harga"),
                    SizedBox(height: 10),
                    CustomTextField(
                        controller: stokController, label: "Stok"),
                    SizedBox(height: 20),
                    CustomButton(text: "Simpan", onPressed: submit),
                  ],
                ),
              ),
      ),
    );
  }
}
