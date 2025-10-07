import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sod/app/routes/app_pages.dart';

import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // CartController controller = Get.put(CartController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Image.asset('assets/icons/icon_backward.png'),
          onPressed: () {
            Get.offNamed(Routes.BOTTOMNAVIGATION);
          },
        ),
        title: Text(
          'Keranjang Belanja',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            // "Pilih Semua" dan "Hapus"
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: false,
                        onChanged: (bool? value) {},
                      ),
                      Text('Pilih Semua'),
                    ],
                  ),
                  Text(
                    'Hapus',
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ),
            // Daftar Produk
            Expanded(
              child: ListView(
                children: [
                  Card(
                    shadowColor: Colors.transparent,
                    child: ListTile(
                      contentPadding: EdgeInsets.all(10),
                      leading: Checkbox(
                        value: true,
                        onChanged: (bool? newValue) {},
                        activeColor: Color(0xff33CC33),
                      ),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/produk_1.png'),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tomat',
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                '100 gr',
                                style: TextStyle(fontSize: 12),
                              ),
                              Text(
                                'Rp 1.600',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: Color(0xFFCFFFCF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.remove,
                                    size: 14,
                                    color: Colors.green,
                                  ),
                                  onPressed: () {
                                    // Implementasikan tindakan untuk tombol "-"
                                  },
                                ),
                                Text(
                                  '1',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.add,
                                    size: 14,
                                    color: Colors.green,
                                  ),
                                  onPressed: () {
                                    // Implementasikan tindakan untuk tombol "+"
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Informasi Order
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background_order_info.png'),
                  scale: 1,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Order Info',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subtotal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Rp77.000',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Ongkos Kirim',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Rp8.470',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Rp200',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              width: Get.width,
              child: ElevatedButton(
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Pesan Sekarang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(
                      width: 7,
                    ),
                    Icon(
                      Icons.arrow_circle_right,
                      color: Colors.white,
                    ),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF33CC33),
                  padding: EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: [
      //       Container(
      //         width: 171,
      //         height: 220,
      //         decoration: BoxDecoration(
      //           image: DecorationImage(
      //             image: AssetImage('assets/images/keranjang_kosong.png'),
      //           ),
      //         ),
      //       ),
      //       SizedBox(
      //         height: 20,
      //       ),
      //       Text(
      //         'Yah Keranjangnya Kosong',
      //         style: TextStyle(
      //           fontSize: 18,
      //           fontWeight: FontWeight.w700,
      //         ),
      //       ),
      //       SizedBox(
      //         height: 10,
      //       ),
      //       Text(
      //         'Yuk Belanja Sekarang',
      //         style: TextStyle(
      //           fontSize: 14,
      //         ),
      //       ),
      //       SizedBox(
      //         height: 20,
      //       ),
      //       SizedBox(
      //         width: 154,
      //         child: ElevatedButton(
      //           onPressed: () {},
      //           child: Text(
      //             'Belanja Sekarang',
      //             style: TextStyle(
      //               color: Colors.white,
      //               fontSize: 16,
      //             ),
      //           ),
      //           style: ElevatedButton.styleFrom(
      //             backgroundColor: Color(0xFF33CC33),
      //             padding: EdgeInsets.symmetric(
      //               vertical: 14,
      //             ),
      //             shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(8)),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}

Widget _buildShoppingItem(
    String imageUrl, String name, String weight, double price, int quantity) {
  return Card(
    child: ListTile(
      leading: Checkbox(
        value: false,
        onChanged: (bool? value) {},
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: TextStyle(fontSize: 16)),
          Text(weight, style: TextStyle(fontSize: 12)),
          Text('Rp $price',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.remove),
            onPressed: () {
              // Implementasikan tindakan untuk tombol "-"
            },
          ),
          Text('$quantity'),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // Implementasikan tindakan untuk tombol "+"
            },
          ),
        ],
      ),
    ),
  );
}
