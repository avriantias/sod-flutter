import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/bottomnavigation_controller.dart';

class BottomnavigationView extends GetView<BottomnavigationController> {
  const BottomnavigationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SafeArea(
          child: controller.screen[controller.CurentIndex.value],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
            backgroundColor: Colors.white,
            selectedIconTheme: IconThemeData(
              color: Color(0xFF33CC33),
            ),
            unselectedIconTheme: IconThemeData(color: Colors.grey[400]),
            selectedItemColor: Color(0xFF33CC33),
            unselectedItemColor: Colors.grey[400],
            landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
            type: BottomNavigationBarType.fixed,
            currentIndex: controller.CurentIndex.value,
            onTap: (index) => controller.SetIndex(index),
            items: [
              BottomNavigationBarItem(
                  icon: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(controller.CurentIndex.value == 0
                            ? 'assets/icons/icon_beranda_active.png'
                            : 'assets/icons/icon_beranda.png'),
                      ),
                    ),
                  ),
                  label: 'Beranda'),
              BottomNavigationBarItem(
                  icon: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(controller.CurentIndex.value == 1
                            ? 'assets/icons/icon_pesanan_active.png'
                            : 'assets/icons/icon_pesanan.png'),
                      ),
                    ),
                  ),
                  label: 'Pesanan'),
              BottomNavigationBarItem(
                  icon: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(controller.CurentIndex.value == 2
                            ? 'assets/icons/icon_profile_profile.png'
                            : 'assets/icons/icon_profile.png'),
                      ),
                    ),
                  ),
                  label: 'Profil'),
            ]),
      ),
    );
  }
}
