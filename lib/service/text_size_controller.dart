import 'package:get/get.dart';

class TextSizeController extends GetxController {
  final textScale = 1.0.obs; // 1.0 = taille normale

  void increaseText() {
    if (textScale.value < 1.5) {
      textScale.value += 0.1;
    }
  }

  void decreaseText() {
    if (textScale.value > 0.8) {
      textScale.value -= 0.1;
    }
  }

  void resetText() {
    textScale.value = 1.0;
  }
}
