part of 'weather_bloc.dart';

@immutable
sealed class WeatherEvent {}

final class TemperatureCityEvent extends WeatherEvent{
  TemperatureCityEvent({required this.lon, required this.lat});

 final String lon;
 final String lat;

}