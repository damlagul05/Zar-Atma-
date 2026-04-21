import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutterders1/zaratmabutonu.dart';

class Zaratma extends StatefulWidget {
  const Zaratma({super.key});

  @override
  State<Zaratma> createState() => _ZaratmaState();
}

class _ZaratmaState extends State<Zaratma> {
  var ilkresim = 'assets/images/zar1.png';
  var ikinciresim = 'assets/images/zar1.png';
  var ucuncuresim = 'assets/images/zar1.png';

  int ilkzar = 1;
  int ikincizar = 1;
  int ucuncuzar = 1;
  void zaratma() {
    ilkzar = Random().nextInt(6) + 1;
    ikincizar = Random().nextInt(6) + 1;
    ucuncuzar = Random().nextInt(6) + 1;
    setState(() {
      ilkresim = 'assets/images/zar$ilkzar.png';
      ikinciresim = 'assets/images/zar$ikincizar.png';
      ucuncuresim = 'assets/images/zar$ucuncuzar.png';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("3 zar atışı"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: Image.asset(ilkresim, width: 100)),
              SizedBox(width: 50),
              Expanded(child: Image.asset(ikinciresim, width: 100)),
              SizedBox(width: 50),
              Expanded(child: Image.asset(ucuncuresim, width: 100)),
            ],
          ),
          SizedBox(height: 50),
          Zaratmabutonu(
            sabitrenk: Colors.purple.shade100,
            butonrengi: Colors.green.shade300,
            onPressed: zaratma,
          ),
        ],
      ),
    );
  }
}
