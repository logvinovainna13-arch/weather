import 'package:flutter/material.dart';
import 'package:weather1/data/models/city_model.dart';
import 'package:weather1/data/models/weather_model.dart';
import 'package:weather1/data/repository/weather_repository.dart';

class WeatherPage extends StatefulWidget {
  final CityModel city;

  const WeatherPage({super.key, required this.city});

  @override
  State<StatefulWidget> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final WeatherRepository _repository = WeatherRepository();
  late Future<WeatherModel> _weatherFuture;

  @override
  void initState() {
    super.initState();
    _weatherFuture = _repository.getTemperature(
      widget.city.lat,
      widget.city.lon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.city.displayName}'),
      ),
      body: Center(
        child: FutureBuilder<WeatherModel>(
          future: _weatherFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator.adaptive();
            } else if (snapshot.hasError) {
              return const Text(
                'Переделывай',
                style: TextStyle(fontSize: 40, color: Colors.red),
              );
            } else if (snapshot.hasData) {
              final weather = snapshot.data!;
              return Text(
                '${weather.temperature} ${weather.temperatureUnit}',
                style: const TextStyle(fontSize: 60),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
