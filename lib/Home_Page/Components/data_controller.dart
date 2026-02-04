import 'package:dio/dio.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';

Map<String, dynamic> performanceLists = {};
Future<bool> getPerformanceDataController({required String salesmanId}) async {
  var response = await dio.get(
    "$getPerformanceUrl/$salesmanId",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
  );
  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      // performanceLists = Map<String, dynamic>.from(result["data"]);

      List<dynamic> performance = List.from(result["data"]["performance"]);
      performance.removeWhere(
          (item) => item["label"].toString().toLowerCase() == "sales");

      // Assign the modified data back
      Map<String, dynamic> cleanedData =
          Map<String, dynamic>.from(result["data"]);
      cleanedData["performance"] = performance;

      performanceLists = cleanedData;

      return true;
    } else {
      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}
