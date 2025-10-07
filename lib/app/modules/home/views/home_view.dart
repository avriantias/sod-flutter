import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:badges/badges.dart' as badges;
import 'package:sod/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    HomeController controller = Get.put(HomeController());
    return Scaffold(
      // appBar: AppBar(
      //   title:
      //   centerTitle: false,

      // ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lokasi',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Colors.black,
                      size: 20,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Rumah',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: Colors.black,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari sayuran disini..',
                        hintStyle: TextStyle(color: Colors.grey),
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Badge(
                  isLabelVisible: false,
                  child: badges.Badge(
                    position: badges.BadgePosition.topEnd(
                      top: -10,
                      end: -5,
                    ),
                    showBadge: true,
                    ignorePointer: false,
                    onTap: () => Get.offAllNamed(Routes.CART),
                    badgeContent: Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    badgeStyle: badges.BadgeStyle(
                      shape: badges.BadgeShape.square,
                      badgeColor: Color(0xFF33CC33),
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    badgeAnimation: badges.BadgeAnimation.rotation(
                      animationDuration: Duration(seconds: 1),
                      colorChangeAnimationDuration: Duration(seconds: 1),
                      loopAnimation: false,
                      curve: Curves.fastOutSlowIn,
                      colorChangeAnimationCurve: Curves.easeInCubic,
                    ),
                    child: Icon(Icons.shopping_cart_outlined),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CarouselSlider(
                  options: CarouselOptions(
                    viewportFraction: 1,
                    height: 160,
                    autoPlay: true,
                    autoPlayAnimationDuration: Duration(
                      milliseconds: 500,
                    ),
                    onPageChanged: (index, reason) =>
                        controller.index.value = index,
                  ),
                  items: [1, 2, 3].map(
                    (i) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/carousel_image.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ).toList(),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [1, 2, 3].asMap().entries.map(
                    (entry) {
                      return GestureDetector(
                        onTap: () =>
                            controller.carouselC.animateToPage(entry.key),
                        child: Container(
                          width: controller.index == entry.key ? 30 : 8,
                          height: 8.0,
                          margin: EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: controller.index == entry.key
                                ? Color(0xFF33CC33)
                                : Colors.grey[400],
                            // .withOpacity(
                            //     controller.index == entry.key ? 0.9 : 0.2),
                          ),
                        ),
                      );
                    },
                  ).toList(),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Ketegori',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          // margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/icons/icon_categori_1.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          width: 64,
                          child: Text(
                            'Sayuran Daun',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Text(
              'Semua Sayuran',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.7,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Image.asset(
                                'assets/images/produk_1.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tomat',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  '100 gr',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                                // SizedBox(height: 4),
                                Text(
                                  'Rp. 1.600',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 21,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: IconButton(
                          icon:
                              Icon(Icons.add_box_rounded, color: Colors.green),
                          onPressed: () {
                            Get.bottomSheet(
                              Container(
                                padding: EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20.0),
                                    topRight: Radius.circular(20.0),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Center(
                                      child: Container(
                                        width: 50,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/produk_1.png',
                                          width: 70,
                                          height: 70,
                                        ),
                                        SizedBox(width: 16),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Tomat',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 18,
                                              ),
                                            ),
                                            Text(
                                              '100 gr, 250 gr, 1 kg',
                                              style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12,
                                              ),
                                            ),
                                            // SizedBox(height: 4),
                                            Text(
                                              'Rp. 1.600',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'Pilih Varian',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Obx(() => ChoiceChip(
                                              label: Text('250 gram'),
                                              selected: controller
                                                      .selectedVarian.value ==
                                                  0,
                                              selectedColor: Colors.green[100],
                                              backgroundColor: Colors.grey[200],
                                              labelStyle: TextStyle(
                                                color: controller.selectedVarian
                                                            .value ==
                                                        0
                                                    ? Colors.green
                                                    : Colors.grey,
                                              ),
                                              onSelected: (bool selected) {
                                                controller.selectVarian(0);
                                              },
                                            )),
                                        SizedBox(width: 8),
                                        Obx(() => ChoiceChip(
                                              label: Text('500 gram'),
                                              selected: controller
                                                      .selectedVarian.value ==
                                                  1,
                                              selectedColor: Colors.green[100],
                                              backgroundColor: Colors.grey[200],
                                              labelStyle: TextStyle(
                                                color: controller.selectedVarian
                                                            .value ==
                                                        1
                                                    ? Colors.green
                                                    : Colors.grey,
                                              ),
                                              onSelected: (bool selected) {
                                                controller.selectVarian(1);
                                              },
                                            )),
                                        SizedBox(width: 8),
                                        Obx(() => ChoiceChip(
                                              label: Text('1 kg'),
                                              selected: controller
                                                      .selectedVarian.value ==
                                                  2,
                                              selectedColor: Colors.green[100],
                                              backgroundColor: Colors.grey[200],
                                              labelStyle: TextStyle(
                                                color: controller.selectedVarian
                                                            .value ==
                                                        2
                                                    ? Colors.green
                                                    : Colors.grey,
                                              ),
                                              onSelected: (bool selected) {
                                                controller.selectVarian(2);
                                              },
                                            )),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'Stok : 5',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Pilih Jumlah',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700),
                                        ),
                                        Container(
                                          height: 34,
                                          decoration: BoxDecoration(
                                            color: Color(0xFFCFFFCF),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.remove,
                                                    size: 14,
                                                    color: Colors.green),
                                                onPressed: () {
                                                  controller
                                                      .decrementQuantity();
                                                },
                                              ),
                                              Obx(() => Text(
                                                    '${controller.quantity.value}',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black,
                                                    ),
                                                  )),
                                              IconButton(
                                                icon: Icon(Icons.add,
                                                    size: 14,
                                                    color: Colors.green),
                                                onPressed: () {
                                                  controller
                                                      .incrementQuantity();
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    SizedBox(
                                      width: Get.width,
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        child: Text(
                                          'Tambah Ke Keranjang',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Color(0xFF33CC33),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
