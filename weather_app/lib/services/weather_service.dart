import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = '4d103a682d6c5f151a72c5352e663283'
      '';
  static const String baseUrl = 'https://api.openweather.org/data/2.5/weather';


  static Future<Weather> getWeather(String cityName) async {
    try {
      //Step 1: Construct the complete API URL
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';
      //Step 2: Make the http get request
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'COntent-Type': 'application/json'},
      );
      //Step 3:
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found,Please Check the spelling');
      }
      else {
        throw Exception('Failed to load Weather, status: ${response.statusCode}');
      }
    }
    catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }
}