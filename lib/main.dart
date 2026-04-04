import 'package:flutter/material.dart';
import 'package:latihan/ui/column_widget.dart';
import 'package:latihan/ui/produk_form.dart';
import 'package:latihan/ui/hello_word.dart';
import 'package:latihan/ui/row_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menampilkan hello word',
      home: Produkform()
    );
  }
}