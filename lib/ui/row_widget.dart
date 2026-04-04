import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Widget Column')),
        body: Row(
          children: [
            Text('Row1'),
            Text('Row2'),
            Text('Row3'),
            Text('Row4'),
          ],
        ),
    );
  }
}