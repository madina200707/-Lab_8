import 'package:dio/dio.dart';
import 'rest_client.dart';

class ApiService {
  late RestClient client;

  ApiService() {
    final dio = Dio();
    client = RestClient(dio);
  }
}