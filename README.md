# Weather App 🌤️

A simple Flutter weather app that fetches real-time weather data using the OpenWeatherMap API.

## Features

- 🔍 Search weather by city name
- 🌡️ Displays temperature, condition, humidity, and wind speed
- ⚡ Async API calls with loading indicator
- ❌ Error handling for invalid city names

## Tech Stack

- **Flutter** — UI framework
- **Dart** — programming language
- **http** package — API requests
- **OpenWeatherMap API** — weather data source

## Project Structure

```
lib/
├── main.dart              # App entry point
├── models/
│   └── weather.dart       # Weather data model
├── pages/
│   └── homescreen.dart    # Main UI screen
└── weather_service.dart   # API service layer
```

## Getting Started

### Prerequisites

- Flutter SDK installed
- An OpenWeatherMap API key ([get one free here](https://openweathermap.org/api))

### Setup

1. Clone the repo:
   ```bash
   git clone https://github.com/jCynth/weather_app.git
   cd weather_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Add your API key in `weather_service.dart`:
   ```dart
   final apiKey = 'YOUR_API_KEY_HERE';
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## How It Works

1. User types a city name and hits enter (or taps the search icon).
2. The app calls OpenWeatherMap's API for that city.
3. The JSON response is parsed into a `Weather` object.
4. The UI updates to show temperature, condition, humidity, and wind speed.
5. Check screenshot folder to see the interface.

## Learning Focus

This project was built to practice:
- REST API integration
- JSON parsing in Dart
- `async`/`await` and `Future`
- Conditional UI rendering based on state

## License

This project is open source and available for learning purposes.
