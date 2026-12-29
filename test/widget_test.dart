import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/providers/theme_provider.dart';
import 'package:weather_app/services/weather_service.dart';

void main() {
  group('WeatherModel.fromJson', () {
    test('lit une réponse complète d\'OpenWeather', () {
      final meteo = WeatherModel.fromJson({
        'name': 'Dakar',
        'sys': {'country': 'SN'},
        'main': {'temp': 27.6, 'feels_like': 30, 'humidity': 78},
        'wind': {'speed': 5},
        'weather': [
          {'description': 'ciel dégagé', 'icon': '01d'}
        ],
        'coord': {'lat': 14.69, 'lon': -17.44},
      });

      expect(meteo.cityName, 'Dakar');
      expect(meteo.country, 'SN');
      expect(meteo.tempFormatted, '28°C');
      expect(meteo.feelsLikeFormatted, '30°C');
      expect(meteo.humidity, 78);
      expect(meteo.iconUrl, contains('01d'));
      expect(meteo.lon, -17.44);
    });

    test('garde des valeurs par défaut si des champs manquent', () {
      final meteo = WeatherModel.fromJson({'name': 'Dakar'});

      expect(meteo.country, '');
      expect(meteo.temperature, 0);
      expect(meteo.icon, '01d');
    });
  });

  test('les cinq villes sont demandées, Dakar en premier', () {
    expect(WeatherService.cities, hasLength(5));
    expect(WeatherService.cities.first, 'Dakar');
  });

  test('sans clé API, le message explique quoi faire', () {
    expect(
      () => WeatherService().getWeatherForCity('Dakar'),
      throwsA(predicate((e) => '$e'.contains('OPENWEATHER_API_KEY'))),
    );
  });

  test('le bouton de thème passe du clair au sombre', () {
    final theme = ThemeProvider();
    var avertis = 0;
    theme.addListener(() => avertis++);

    expect(theme.isDark, isFalse);
    theme.toggleTheme();
    expect(theme.isDark, isTrue);
    expect(avertis, 1);
  });
}
