import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterbloctutorial/bloc/weather_bloc.dart';
import 'package:flutterbloctutorial/cubit/weather_cubit.dart';
import 'package:flutterbloctutorial/data/weather_repository.dart';
import 'package:flutterbloctutorial/pages/weather%20_search_pages.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: BlocProvider(
        create: (context) => WeatherBloc(FakeWeatherRepository()),
        child: WeatherSearchPage(),
      ),
    );
  }
}
