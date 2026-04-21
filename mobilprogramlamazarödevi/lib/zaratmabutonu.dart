import 'package:flutter/material.dart';

class Zaratmabutonu extends StatelessWidget {

  final VoidCallback onPressed;
  final Color sabitrenk;
  final Color butonrengi;
  const Zaratmabutonu({
    Key? key,
    required this.sabitrenk,
    required this.butonrengi,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: butonrengi,
        foregroundColor: sabitrenk,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text("Sayı üretmek için tıklayınız."),
    );
  }
}
