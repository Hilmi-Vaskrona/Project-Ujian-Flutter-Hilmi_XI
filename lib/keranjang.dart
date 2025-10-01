import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ujian_flutter_2/ulasan.dart';

class KeranjangPage extends StatefulWidget {
  @override
  State<KeranjangPage> createState() => _KeranjangPageState();
}

class _KeranjangPageState extends State<KeranjangPage> {
  int qtyPixel = 0;
  int qtyAirpods = 0;
  int qtyRog = 0;

  double hargaPixel = 246.99;
  double hargaAirpods = 158.99;
  double hargaRog = 617.99;
  double ongkir = 1.49;

  @override
  Widget build(BuildContext context) {
    double subtotal = (hargaPixel * qtyPixel) +
        (hargaAirpods * qtyAirpods) +
        (hargaRog * qtyRog);

    double total = subtotal + ongkir;

    return Scaffold(
      backgroundColor: Color(0xFF1A2530),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        "My Cart",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Item Cart
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: cartItem(
                "Google Pixel 9",
                hargaPixel,
                qtyPixel,
                "assets/handphone.png",
                Color(0xFF0B0B0B),
                onMinus: () => setState(() {
                  if (qtyPixel > 0) qtyPixel--;
                }),
                onPlus: () => setState(() => qtyPixel++),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: cartItem(
                "Apple Airpods",
                hargaAirpods,
                qtyAirpods,
                "assets/tws.png",
                Colors.white,
                onMinus: () => setState(() {
                  if (qtyAirpods > 0) qtyAirpods--;
                }),
                onPlus: () => setState(() => qtyAirpods++),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: cartItem(
                "ROG Strix Scar",
                hargaRog,
                qtyRog,
                "assets/laptop.png",
                Color(0xFF1A1A1A),
                onMinus: () => setState(() {
                  if (qtyRog > 0) qtyRog--;
                }),
                onPlus: () => setState(() => qtyRog++),
              ),
            ),

            Spacer(),

            // Footer
            Container(
              decoration: BoxDecoration(
                color: Color(0xFF24303F),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Text("Subtotal",
                            style: GoogleFonts.poppins(
                                color: Colors.white70)),
                        Spacer(),
                        Text("\$${subtotal.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(color: Colors.white)),
                      ],
                    ),
                  ),
                  SizedBox(height: 6),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Text("Delivery fee",
                            style: GoogleFonts.poppins(
                                color: Colors.white70)),
                        Spacer(),
                        Text("\$${ongkir.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(color: Colors.white)),
                      ],
                    ),
                  ),
                  Divider(color: Colors.white24, height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Text("Total Cost",
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600)),
                        Spacer(),
                        Text("\$${total.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (qtyPixel == 0 && qtyAirpods == 0 && qtyRog == 0) {
                          // Jika semua qty = 0
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Anda belum menentukan jumlah barang",
                                style: GoogleFonts.poppins(color: Colors.white),
                              ),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        } else {
                          // Jika ada qty > 0
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Checkout berhasil",
                                style: GoogleFonts.poppins(color: Colors.white),
                              ),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 3),
                            ),
                          );

                          Future.delayed(Duration(seconds: 3), () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UlasanPage(),
                              ),
                            );
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF5B9EE1),
                        padding: EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: Text(
                        "Checkout",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Item Keranjang
  Widget cartItem(String name, double price, int qty, String imgPath,
      Color colorBox,
      {required VoidCallback onMinus, required VoidCallback onPlus}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Frame gambar
        Container(
          width: 80,
          height: 80,
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFF161F28),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Image.asset(
            imgPath,
            fit: BoxFit.contain,
          ),
        ),

        SizedBox(width: 20),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              Text("\$${price.toStringAsFixed(2)}",
                  style: GoogleFonts.poppins(color: Colors.white70)),
              SizedBox(height: 6),
              Row(
                children: [
                  IconButton(
                    onPressed: onMinus,
                    icon: Icon(Icons.remove, color: Colors.white),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                  SizedBox(width: 8),
                  Text("$qty",
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontSize: 16)),
                  SizedBox(width: 8),
                  IconButton(
                    onPressed: onPlus,
                    icon: Icon(Icons.add, color: Color(0xFF5B9EE1)),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              )
            ],
          ),
        ),
        Column(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: colorBox,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white),
              ),
            ),
            SizedBox(height: 8),
            Icon(Icons.delete, color: Colors.white70),
          ],
        ),
      ],
    );
  }
}
