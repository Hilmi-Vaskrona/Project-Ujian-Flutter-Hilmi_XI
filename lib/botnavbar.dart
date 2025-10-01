import 'package:flutter/material.dart';
import 'package:ujian_flutter_2/home.dart';
import 'package:ujian_flutter_2/keranjang.dart';

class BotNavbar extends StatefulWidget {
  final int initialIndex;

  const BotNavbar({super.key, this.initialIndex = 0});

  @override
  State<BotNavbar> createState() => _BotNavbarState();
}

class _BotNavbarState extends State<BotNavbar> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> pages = [
    HomePage(),
    KeranjangPage(),
    Center(child: Text('Ini halaman Profile, maaf kagak ada profile nya yee ~')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xff161F28),
        selectedItemColor: Color(0xff5B9EE1),
        unselectedItemColor: Color(0xff707B81),
        selectedLabelStyle: TextStyle(fontSize: 14),
        unselectedLabelStyle: TextStyle(fontSize: 14),
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Keranjang'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
