part of 'city_bloc.dart';

@immutable
sealed class CityEvent {}

final class SearchCityEvent extends CityEvent{
  SearchCityEvent({required this.name});

  final String name;

}
