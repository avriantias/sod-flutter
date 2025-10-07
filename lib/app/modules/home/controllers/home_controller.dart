import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeController extends GetxController {
  RxInt index = 0.obs;
  final CarouselController carouselC = CarouselController();

  var selectedVarian = 0.obs; // Observable untuk varian yang dipilih
  var quantity = 3.obs; // Observable untuk jumlah produk

  void selectVarian(int index) {
    selectedVarian.value = index;
  }

  void incrementQuantity() {
    quantity.value++;
  }

  void decrementQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}
