
import 'package:get/get.dart';

import 'package:material_ui/material_ui.dart';
import 'package:product_id_app/src/app.dart';
import 'package:product_id_app/src/controllers/product_controller.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();

  Get.put(ProductController());
  runApp(const App());
}
