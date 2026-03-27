import 'package:flutter/material.dart';
import 'package:flutter_praktikum4/ui/produk_detail.dart';
import 'package:flutter_praktikum4/ui/produk_form.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({Key? key}) : super(key: key);

  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  // [EDIT] list produk menggunakan Map agar tidak perlu file model
  final List<Map<String, dynamic>> _listProduk = [
    {'kodeProduk': 'A001', 'namaProduk': 'Kulkas', 'harga': 2000000},
    {'kodeProduk': 'A002', 'namaProduk': 'TV', 'harga': 3000000},
    {'kodeProduk': 'A003', 'namaProduk': 'Mesin Cuci', 'harga': 4000000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Produk"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () async {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // [EDIT] kirim callback onSimpan ke ProdukForm
                  builder: (context) => ProdukForm(
                    onSimpan: (kode, nama, harga) {
                      // [EDIT] tambahkan produk baru ke list dan update UI
                      setState(() {
                        _listProduk.add({
                          'kodeProduk': kode,
                          'namaProduk': nama,
                          'harga': harga,
                        });
                      });
                    },
                  ),
                ),
              );
            },
          )
        ],
      ),
      // [EDIT] ganti ListView hardcoded dengan ListView.builder dari _listProduk
      body: ListView.builder(
        itemCount: _listProduk.length,
        itemBuilder: (context, index) {
          return ItemProduk(
            kodeProduk: _listProduk[index]['kodeProduk'],
            namaProduk: _listProduk[index]['namaProduk'],
            harga: _listProduk[index]['harga'],
          );
        },
      ),
    );
  }
}

class ItemProduk extends StatelessWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  const ItemProduk({Key? key, this.kodeProduk, this.namaProduk, this.harga})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(namaProduk.toString()),
          subtitle: Text(harga.toString()),
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}