import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather1/data/ui/city/bloc/city_bloc.dart';

import '../weather/weather_page.dart';

class CityPage extends StatefulWidget {
  const CityPage({super.key});

  @override
  State<CityPage> createState() => _CityPageState();
}

class _CityPageState extends State<CityPage> {
  final CityBloc _cityBloc = CityBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 100),
          TextField(
            onChanged: (value) {
              _cityBloc.add(SearchCityEvent(name: value));
            },
          ),
          Expanded(
            child: BlocBuilder<CityBloc, CityState>(
              bloc: _cityBloc,
              builder: (context, state) {
                if (state is ErrorCityState) {
                  return Text(
                    'Переделывай',
                    style: TextStyle(fontSize: 50, color: Colors.red),
                  );
                } else if (state is LoadingCityState) {
                  return CircularProgressIndicator.adaptive();
                } else if (state is LoadedCityState) {
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          itemCount: state.list.length,
                          separatorBuilder: (context, index) => Divider(),
                          itemBuilder: (context, index) {
                            return InkWell(
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => WeatherPage(
                                        city: state.list[index],
                                      ),
                                    ),
                                  );
                                },
                              child: Text(
                              '${state.list[index].displayName}',
                              style: TextStyle(fontSize: 50),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                } else {
                  return TextButton(onPressed: () {}, child: Text('Load'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
