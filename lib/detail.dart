import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ujian_flutter_2/botnavbar.dart';
import 'package:ujian_flutter_2/cart_items.dart';

class DetailPage extends StatefulWidget {
  final String name;
  final double price;
  final String imgPath;
  final List<Color> colors;

  const DetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.imgPath,
    required this.colors,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int selectedColorIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2530),
      body: SafeArea(
        child: Column(
          children: [
            // Bagian gambar & tombol atas
            Expanded(
              flex: 5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 60,
                    child: Image.asset(
                      widget.imgPath,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    top: 30,
                    child: CircleAvatar(
                      backgroundColor: const Color(0xFF132033),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          size: 16,
                          color: Colors.white,
                        ),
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
                      backgroundColor: const Color(0xFF132033),
                      child: IconButton(
                        icon: const Icon(
                          Icons.shopping_cart,
                          size: 18,
                          color: Colors.white,
                        ),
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

            // Bagian detail produk
            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                decoration: const BoxDecoration(
                  color: Color(0xFF161F28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "BEST SELLER",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF5B9EE1),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.name,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "\$${widget.price.toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "${widget.name} is one of the best products with modern design and advanced features...",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF707B81),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Pilihan warna
                    Text(
                      "Colors",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: List.generate(widget.colors.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedColorIndex = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: widget.colors[index],
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: selectedColorIndex == index
                                    ? const Color(0xFF5B9EE1)
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    const Spacer(),

                    // Harga + tombol add to cart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Price",
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF707B81),
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "\$${widget.price.toStringAsFixed(2)}",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5B9EE1),
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            cartItems.add(
                              CartItem(
                                name: widget.name,
                                price: widget.price,
                                imgPath: widget.imgPath,
                                colorBox:
                                    widget.colors[selectedColorIndex],
                              ),
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Added to cart!"),
                                duration: Duration(seconds: 1),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          child: Text(
                            "Add To Cart",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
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
