import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ujian_flutter_2/botnavbar.dart';
import 'package:ujian_flutter_2/cart_service.dart';
import 'package:ujian_flutter_2/detail.dart';
import 'package:ujian_flutter_2/gabut.dart';
import 'package:ujian_flutter_2/home.dart';
import 'package:ujian_flutter_2/keranjang.dart';
import 'package:ujian_flutter_2/login.dart';
import 'package:ujian_flutter_2/ulasan.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartService(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}