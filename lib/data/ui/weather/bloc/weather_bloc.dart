import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather1/data/models/weather_model.dart';
import 'package:weather1/data/repository/weather_repository.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository = WeatherRepository();
  WeatherBloc() : super(WeatherInitial()) {
    on<TemperatureCityEvent>((event, emit) async {
      try{
        emit(LoadingWeatherState());
        final WeatherModel weatherModel = await repository.getTemperature(
            event.lat,
            event.lon
        );
        emit(LoadedWeatherState(weatherModel: weatherModel));
      } catch (e, s) {
        print (e);
        print(s);
        emit(ErrorWeatherState());
      }
    });
  }
}
