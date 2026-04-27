import 'package:get/get.dart';
import '../core/dummy_data.dart';

class ProfileController extends GetxController {
  final user = DummyData.currentUser.obs;
}
