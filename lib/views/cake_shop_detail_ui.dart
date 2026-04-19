import 'package:flutter/material.dart';
import 'package:flutter_cake_shop_app/models/cake_shop.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class CakeShopDetailUi extends StatefulWidget {
  final CakeShop cakeShop;

  const CakeShopDetailUi({super.key, required this.cakeShop});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  Future<void> _callPhone(String phone) async {
    final Uri uri = Uri.parse("tel:$phone");
    if (!await launchUrl(uri)) {
      throw "ไม่สามารถโทรได้";
    }
  }

  Future<void> _openWebsite(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "ไม่สามารถเปิดเว็บไซต์ได้";
    }
  }

  Future<void> _openFacebook(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "ไม่สามารถเปิด Facebook ได้";
    }
  }

  @override
  Widget build(BuildContext context) {
    final cakeShop = widget.cakeShop;

    final double lat = double.parse(cakeShop.latitude);
    final double lng = double.parse(cakeShop.longitude);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          cakeShop.name,
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // รูปบน
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    cakeShop.image1,
                    width: 160,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // รูป 2 รูปล่าง
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      cakeShop.image2,
                      width: 160,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      cakeShop.image3,
                      width: 160,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ชื่อร้าน
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    const Text(
                      "ชื่อร้าน ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Text("🏪"),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  cakeShop.name,
                  style: const TextStyle(fontSize: 15),
                ),
              ),

              const SizedBox(height: 12),

              // เวลาเปิดปิด
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    const Text(
                      "เวลาเปิดปิด ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Text("⏰"),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  cakeShop.openCloseTime,
                  style: const TextStyle(fontSize: 15),
                ),
              ),

              const SizedBox(height: 12),

              // รายละเอียด
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    const Text(
                      "รายละเอียดของร้าน ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Text("🍵"),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  cakeShop.description,
                  style: const TextStyle(fontSize: 14),
                ),
              ),

              const SizedBox(height: 12),

              // ที่อยู่
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    const Text(
                      "ที่อยู่ของร้าน ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Text("🚩"),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  cakeShop.address,
                  style: const TextStyle(fontSize: 14),
                ),
              ),

              const SizedBox(height: 15),

              // ปุ่มโทร
              SizedBox(
                width: 180,
                height: 45,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _callPhone(cakeShop.phone);
                  },
                  icon: const Icon(Icons.call, color: Color.fromARGB(255, 0, 0, 0)),
                  label: Text(
                    cakeShop.phone,
                    style: const TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Website
              Row(
                children: [
                  const Icon(Icons.language, color: Colors.orange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      cakeShop.website,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _openWebsite(cakeShop.website);
                    },
                    icon: const Icon(Icons.link),
                  )
                ],
              ),

              // Facebook
              Row(
                children: [
                  const Icon(Icons.facebook, color: Colors.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      cakeShop.facebook,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _openFacebook(cakeShop.facebook);
                    },
                    icon: const Icon(Icons.link),
                  )
                ],
              ),

              const SizedBox(height: 15),

              // แผนที่
              SizedBox(
                height: 280,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(lat, lng),
                    initialZoom: 16,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                      userAgentPackageName: 'com.example.flutter_cake_shop_app',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(lat, lng),
                          width: 80,
                          height: 80,
                          child: const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 45,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}