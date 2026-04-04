import 'package:flutter/material.dart';
import 'package:latihan/ui/produk_detail.dart';

class Produkform extends StatefulWidget {
  @override
  _Produkformstate createState() => _Produkformstate();
}

// class _Produkformstate extends State<Produkform> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Form Produk')),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             TextField(decoration: InputDecoration(labelText: "Kode Produk")),
//             TextField(decoration: InputDecoration(labelText: "Nama Produk")),
//             TextField(decoration: InputDecoration(labelText: "Harga Produk")),
//             ElevatedButton(child: Text('Simpan'), onPressed: () {}),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _Produkformstate extends State<Produkform> {
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textboxkodeproduk(),
            _textboxnamaproduk(),
            _textboxhargaproduk(),
            _tombolsimpan(),
          ],
        ),
      ),
    );
  }

  _textboxkodeproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukTextboxController,
    );
  }

  _textboxnamaproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController,
    );
  }

  _textboxhargaproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Harga Produk"),
      controller: _hargaProdukTextboxController,
    );
  }

  _tombolsimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kode_produk = _kodeProdukTextboxController.text;
        String nama_produk = _namaProdukTextboxController.text;
        int harga = int.parse(_hargaProdukTextboxController.text);

        Navigator.of(context).push(
          new MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeproduk: kode_produk,
              namaproduk: nama_produk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}
