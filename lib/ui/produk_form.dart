import 'package:flutter/material.dart';
import 'package:flutter_praktikum4/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  final Function(String, String, int) onSimpan;

  const ProdukForm({Key? key, required this.onSimpan}) : super(key: key);
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Produk'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            _tombolSimpan()
          ],
        ),
      ),
    );
  }

  _textboxKodeProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukTextboxController,
    );
  }

  _textboxNamaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController,
      );
  }

  _textboxHargaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: _hargaProdukTextboxController,
      keyboardType: TextInputType.number,
      );
  }

  _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        widget.onSimpan(
          _kodeProdukTextboxController.text,
          _namaProdukTextboxController.text,
          int.parse(_hargaProdukTextboxController.text),
        );
        Navigator.pop(context);
      },
      child: const Text('Simpan'),
    );
  }
}