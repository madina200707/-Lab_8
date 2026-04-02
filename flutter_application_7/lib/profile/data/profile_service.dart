import 'package:dio/dio.dart';
import 'rest_client.dart';

class ProfileService {
  late RestClient client;

  ProfileService() {
    final dio = Dio();
    client = RestClient(dio);
  }

  Future getProfile() async {
    try {
      final response = await client.getProfile();
      return response;
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}