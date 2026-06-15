import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "00b0fedb682a42db218d6c41bad16238";

  Future<Map<String, dynamic>> getWeather(String city) async {
    try {
      final url =
          "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error["message"] ?? "Failed to fetch weather");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
