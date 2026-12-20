import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

class WeatherWidget extends StatefulWidget {
  const WeatherWidget({super.key});

  @override
  State<WeatherWidget> createState() => _WeatherWidgetState();

  Future<String> getWeatherCondition() async {
    return await _WeatherWidgetState()._getWeatherIconFromAPI();
  }
}

class _WeatherWidgetState extends State<WeatherWidget> {
  final _logger = Logger();
  String _weatherMain = 'unknown';
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _getWeatherIconFromAPI();
  }

  Future<String> _getWeatherIconFromAPI() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _logger.e('Location services are disabled.');
      setState(() {
        _errorMessage = 'Location services are disabled.';
        _isLoading = false;
      });
      return 'unknown';
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _logger.e('Location permissions are denied');
        setState(() {
          _errorMessage = 'Location permissions are denied.';
          _isLoading = false;
        });
        return 'unknown';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _logger.e('Location permissions are permanently denied.');
      setState(() {
        _errorMessage = 'Location permissions are permanently denied.';
        _isLoading = false;
      });
      return 'unknown';
    }

    try {
      Position position = await Geolocator.getCurrentPosition();
      double latitude = position.latitude;
      double longitude = position.longitude;

      await dotenv.load();
      final apiKey = dotenv.env['OPEN_WEATHER_API_KEY'];
      if (apiKey == null) {
        _logger.e('OPEN_WEATHER_API_KEY is not set in .env file');
        setState(() {
          _errorMessage = 'API Key not configured.';
          _isLoading = false;
        });
        return 'unknown';
      }

      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final weatherData = jsonDecode(response.body);
        _weatherMain = weatherData['weather'][0]['main'].toLowerCase();
        return _weatherMain;
      } else {
        _logger.e(
            'Request failed with status: ${response.statusCode}. Body: ${response.body}');
        setState(() {
          _errorMessage = 'Failed to fetch weather data.';
          _isLoading = false;
        });
        return 'unknown';
      }
    } catch (e) {
      _logger.e('Error getting weather: $e');
      setState(() {
        _errorMessage = 'An error occurred while fetching weather data.';
        _isLoading = false;
      });
      return 'unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const CircularProgressIndicator();
    } else if (_errorMessage.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_errorMessage)),
      );
      return Container();
    } else {
      return Text(_weatherMain);
    }
  }
}
