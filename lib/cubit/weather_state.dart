part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {
  const WeatherState();
}

final class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final Weather weather;
  const WeatherLoaded(this.weather);
  @override
  bool operator ==(Object o) {
    if (identical(this, o)) return true;

    return super == o;
  }
}

class WeatherError extends WeatherState {
  final String message;
  const WeatherError(this.message);
  @override
  bool operator ==(Object o) {
    if (identical(this, o)) return true;

    return o is WeatherError && o.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
