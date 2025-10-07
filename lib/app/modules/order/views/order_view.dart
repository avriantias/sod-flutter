import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/order_controller.dart';

class OrderView extends GetView<OrderController> {
  final OrderController controller = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Image.asset('assets/icons/icon_backward.png'),
          onPressed: () {
            // Get.offNamed(Routes.BOTTOMNAVIGATION);
          },
        ),
        title: Text(
          'Daftar Pesanan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          // Navigation Bar
          Obx(
            () => Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  navigationItem('Diproses', 0),
                  navigationItem('Dikirim', 1),
                  navigationItem('Selesai', 2),
                  navigationItem('Dibatalkan', 3),
                ],
              ),
            ),
          ),
          // Content based on selected tab
          Expanded(
            child: Obx(
              () {
                switch (controller.selectedIndex.value) {
                  case 0:
                    return Container(
                      child: Expanded(
                        child: ListView(
                          padding: EdgeInsets.all(10),
                          children: [
                            Card(
                              shadowColor: Colors.transparent,
                              child: ListTile(
                                contentPadding: EdgeInsets.all(10),
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Order ID',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          '#SOD-02823',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                          'Last Status',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          'Pesanan Diproses',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,
                                            color: Color(0xFFFF7029),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Delivered Date',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          'Senin, 6 May 2024',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                          'Total Bill',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(
                                          'Rp. 60.000',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {},
                                          child: Text('Bayar'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  case 1:
                    return Center(child: Text('Dikirim'));
                  case 2:
                    return Center(child: Text('Selesai'));
                  case 3:
                    return Center(child: Text('Dibatalkan'));
                  default:
                    return Center(child: Text('Diproses'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget navigationItem(String title, int index) {
    return GestureDetector(
      onTap: () => controller.updateIndex(index),
      child: Container(
        width: 100,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 2,
              color: controller.selectedIndex.value == index
                  ? Color(0xFF33CC33)
                  : Colors.transparent,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: controller.selectedIndex.value == index
                ? Colors.black
                : Colors.grey,
            fontWeight: controller.selectedIndex.value == index
                ? FontWeight.bold
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
