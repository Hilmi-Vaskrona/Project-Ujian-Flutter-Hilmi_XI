import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ujian_flutter_2/botnavbar.dart';

class DetailPage4 extends StatefulWidget {
  DetailPage4({super.key});

  @override
  State<DetailPage4> createState() => _DetailPage4State();
}

class _DetailPage4State extends State<DetailPage4> {
  int selectedColorIndex = 0;

  final List<Color> colors = [
    Color(0xFFF5F5DC),
    Color(0xFF9CA3AF),
    Color(0xFFA8E6CF),
    Color(0xFF8B5E3C),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A2530),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 60,
                    child: Image.asset(
                      "assets/keyboard.png",
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    top: 30,
                    child: CircleAvatar(
                      backgroundColor: Color(0xFF132033),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back_ios,
                            size: 16, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    top: 30,
                    child: CircleAvatar(
                      backgroundColor: Color(0xFF132033),
                      child: IconButton(
                        icon: Icon(Icons.shopping_cart,
                            size: 18, color: Colors.white),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BotNavbar(initialIndex: 1),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                decoration: BoxDecoration(color: Color(0xFF161F28)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BEST SELLER",
                        style: GoogleFonts.poppins(
                            color: Color(0xFF5B9EE1),
                            fontSize: 14,
                            fontWeight: FontWeight.w400)),
                    SizedBox(height: 6),
                    Text("Epomaker RT100",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500)),
                    SizedBox(height: 16),
                    Text("\$332.99",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w500)),
                    SizedBox(height: 8),
                    Text(
                      "Epomaker RT100 is a retro-style mechanical keyboard with customizable RGB and smooth typing feel.",
                      style: GoogleFonts.poppins(
                          color: Color(0xFF707B81), fontSize: 14),
                    ),
                    SizedBox(height: 20),
                    Text("Colors",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600)),
                    SizedBox(height: 12),
                    Row(
                      children: List.generate(colors.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedColorIndex = index;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 12),
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: colors[index],
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: selectedColorIndex == index
                                    ? Color(0xFF5B9EE1)
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Price",
                                  style: GoogleFonts.poppins(
                                      color: Color(0xFF707B81), fontSize: 16)),
                              Text("\$332.99",
                                  style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500)),
                            ]),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF5B9EE1),
                              padding: EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 30),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30))),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text("Added to cart!"),
                                  duration: Duration(seconds: 1),
                                  backgroundColor: Colors.green),
                            );
                          },
                          child: Text("Add To Cart",
                              style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
