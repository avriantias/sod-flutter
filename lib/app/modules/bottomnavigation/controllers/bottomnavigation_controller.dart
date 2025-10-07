import 'package:get/get.dart';
import 'package:sod/app/modules/home/views/home_view.dart';
import 'package:sod/app/modules/order/views/order_view.dart';

class BottomnavigationController extends GetxController {
  RxInt CurentIndex = 0.obs;

  final screen = [
    HomeView(),
    OrderView(),
  ];

  SetIndex(index) {
    print(index);
    CurentIndex.value = index;
    update();
  }
}
