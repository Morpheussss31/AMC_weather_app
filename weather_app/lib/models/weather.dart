class Weather {
  // Properties that holds weather data
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    //Constructor: iniatializes all fields
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
});

  //Special Constructor that create a Weather object from JSON MAP
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
        city: json['name'] ?? 'Unknown City', //get 'name' from JSON (if use NULL it mean 'Unknown')
        temperature: (json['main']['temp'] ?? 0).toDouble(), // Siya ang nag extract ng Temperature convert to Double Type
        description: json['weather'][0]['main'] ?? 'Unknown',
        humidity: json['main']['humidity'] ?? 0,
        windSpeed: (json["wind"]['speed'] ?? 0).toDouble(),
    );
  }
}