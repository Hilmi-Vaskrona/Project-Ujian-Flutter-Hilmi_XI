import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ujian_flutter_2/detail.dart';
import 'package:ujian_flutter_2/detail2.dart';
import 'package:ujian_flutter_2/detail3.dart';
import 'package:ujian_flutter_2/detail4.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedFilter = "new"; // default: new item

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1B0F1F),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A2530), Color(0xFF1A2530)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Welcome text
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Welcome to",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        Text(
                          "TechHive",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 22),

                  // Search Bar
                  TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                        fontSize: 14,
                      ),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Filter Buttons
                  Row(
                    children: [
                      // New Item
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedFilter == "new"
                                ? Color(0xFF5B9EE1) // aktif
                                : Color(0xff161F28), // non aktif
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                          onPressed: () {
                            setState(() {
                              selectedFilter = "new";
                            });
                          },
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: selectedFilter == "new"
                                ? Colors.white
                                : Color(0xFF707B81),
                          ),
                          label: Text(
                            "New Item",
                            style: GoogleFonts.poppins(
                              color: selectedFilter == "new"
                                  ? Colors.white
                                  : Color(0xFF707B81),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),

                      // Used Item
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedFilter == "used"
                                ? Color(0xFF5B9EE1)
                                : Color(0xff161F28),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                          onPressed: () {
                            setState(() {
                              selectedFilter = "used";
                            });
                          },
                          icon: Icon(
                            Icons.storefront,
                            color: selectedFilter == "used"
                                ? Colors.white
                                : Color(0xFF707B81),
                          ),
                          label: Text(
                            "Used Item",
                            style: GoogleFonts.poppins(
                              color: selectedFilter == "used"
                                  ? Colors.white
                                  : Color(0xFF707B81),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 28),

                  // Produk 2 kolom
                  Column(
                    children: [
                      Row(
                        children: [
                          // Google Pixel 9
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage(
                                      name: "Google Pixel 9",
                                      price: 246.99,
                                      imgPath: "assets/handphone.png",
                                      colors: [
                                        Colors.black,
                                        Colors.white,
                                        Colors.blue,
                                      ],
                                    ),
                                  ),
                                );
                              },
                              child: productCard(
                                image: "assets/handphone.png",
                                title: "Google Pixel 9",
                                price: "\$246.99",
                              ),
                            ),
                          ),
                          SizedBox(width: 20),

                          // Airpods
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage2(
                                      name: "Apple AirPods",
                                      price: 158.99,
                                      imgPath: "assets/tws.png",
                                      description:
                                          "Apple AirPods deliver rich sound, seamless connection with Apple devices, and a sleek charging case.",
                                      colors: [
                                        const Color(0xFFF5F5F5), // Putih
                                        const Color(0xFF0B0B0B), // Hitam
                                        const Color(0xFF1E3A8A), // Biru
                                        const Color(0xFFE89DBB), // Pink
                                      ],
                                    ),
                                  ),
                                );
                              },
                              child: productCard(
                                image: "assets/tws.png",
                                title: "Apple Airpods",
                                price: "\$158.99",
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),

                      // Baris ke-2
                      Row(
                        children: [
                          // ROG
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage3(),
                                  ),
                                );
                              },
                              child: productCard(
                                image: "assets/laptop.png",
                                title: "ROG Strix Scar",
                                price: "\$617.99",
                              ),
                            ),
                          ),
                          SizedBox(width: 20),

                          // Keyboard
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage4(),
                                  ),
                                );
                              },
                              child: productCard(
                                image: "assets/keyboard.png",
                                title: "Epomaker RT100",
                                price: "\$332.99",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk Card Produk biar gak copy-paste
  Widget productCard({
    required String image,
    required String title,
    required String price,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff161F28),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(top: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
                width: double.infinity,
                height: 140,
              ),
            ),
          ),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "BEST SELLER",
              style: GoogleFonts.poppins(
                color: Color(0xFF5B9EE1),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 4),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Text(
              price,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
