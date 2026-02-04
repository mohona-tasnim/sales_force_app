import 'package:dio/dio.dart';
import 'package:sales_force/Custom_Widgets/Native/api_url_links.dart';

// var dio = Dio();
final Dio dio = Dio(BaseOptions(
  // baseUrl: baseUrl, // savedServerLink,
  connectTimeout: const Duration(seconds: 7), // Connection timeout
  sendTimeout: const Duration(seconds: 7), // Send data timeout
  receiveTimeout: const Duration(seconds: 7), // Receive data timeout
));
