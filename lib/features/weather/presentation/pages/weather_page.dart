import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../utils/location_helper.dart';
import '../../bloc/weather_bloc.dart';
import '../../bloc/weather_event.dart';
import '../../bloc/weather_state.dart';
import '../../data/repository/weather_repository.dart';
import '../widgets/weather_card.dart';
import '../widgets/weather_overview.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherBloc(WeatherRepository()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Weather")),
        body: BlocBuilder<WeatherBloc, WeatherState>(
          builder: (context, state) {
            if (state is WeatherInitial) {
              return Center(
                child: ElevatedButton(
                  onPressed: () async {
                    final pos = await getCurrentLocation();
                    print(
                        "Current Location -> Latitude: ${pos.latitude}, Longitude: ${pos.longitude}");
                    context
                        .read<WeatherBloc>()
                        .add(FetchWeather(pos.latitude, pos.longitude));
                  },
                  child: const Text("Fetch Weather"),
                ),
              );
            } else if (state is WeatherLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WeatherLoaded) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.weather.city,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),

                    // Weather Cards Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        WeatherCard(
                          title: "Temperature",
                          value: "${state.weather.temperature}°C",
                          icon: Icons.thermostat,
                        ),
                        WeatherCard(
                          title: "Rainfall",
                          value: "30%", // Placeholder, update with API
                          icon: Icons.water_drop,
                        ),
                        WeatherCard(
                          title: "Humidity",
                          value: "${state.weather.humidity}%",
                          icon: Icons.cloud,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // 7 Days Forecast
                    const Text(
                      "Next 7 Days",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ForecastList(),
                  ],
                ),
              );
            } else if (state is WeatherError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
