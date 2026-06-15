import 'package:flutter/material.dart';
import 'package:weather_app/services/weather_services.dart';
import 'services/weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController controller = TextEditingController();

  final WeatherService weatherService = WeatherService();

  Map<String, dynamic>? weatherData;

  bool isLoading = false;

  Future<void> fetchWeather() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await weatherService.getWeather(controller.text);

      setState(() {
        weatherData = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: "Enter City Name"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: fetchWeather,
              child: const Text("Get Weather"),
            ),

            const SizedBox(height: 20),

            if (isLoading) const CircularProgressIndicator(),

            if (weatherData != null)
              Column(
                children: [
                  Text(
                    weatherData!["name"],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "${weatherData!["main"]["temp"]}°C",
                    style: const TextStyle(fontSize: 40),
                  ),

                  Text(weatherData!["weather"][0]["description"]),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
