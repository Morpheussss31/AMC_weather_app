import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test(
        'should correctly parse a valid JSON response from OpenWeatherMap', () {
      // A realistic sample JSON response for Manila from the OpenWeatherMap API.
      // This represents the structure your app will receive.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 28.3,
          "feels_like": 32.83,
          "temp_min": 27.76,
          "temp_max": 28.3,
          "pressure": 1010,
          "humidity": 81
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.09,
          "deg": 70
        },
        "clouds": {
          "all": 75
        },
        "dt": 1661893876,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1661895929,
          "sunset": 1661940733
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Call the Weather.fromJson factory constructor
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert that the created Weather object has the correct properties
      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila');
      expect(weather.temperature, 28.3);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 81);
      expect(weather.windSpeed, 3.09);
    });

    test('should handle missing optional fields gracefully', () {
      // A JSON where some non-essential fields might be missing.
      // For example, 'wind' might not always be present.
      const String jsonStringWithMissingData = '''
      {
        "weather": [
          {
            "main": "Clear"
          }
        ],
        "main": {
          "temp": 30.0,
          "humidity": 60
        },
        "name": "Manila"
      }
      ''';

      // 1. Decode the JSON
      final Map<String, dynamic> jsonMap = json.decode(
          jsonStringWithMissingData);

      // 2. Create a Weather object
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert that the main fields are parsed and defaults are handled
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 60);

      // Assuming your model sets a default value (like 0.0) for missing fields.
      // If it's nullable, you could expect it to be null.
      // This test depends on your `Weather` model's implementation.
      expect(weather.windSpeed, 0.0);
    });
  });
}
