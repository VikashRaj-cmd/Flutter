# Mausam 🌤️

Mausam is a Flutter-based weather application that provides real-time weather updates for different locations. It fetches data using the OpenWeatherMap API and displays key weather details such as temperature, humidity, wind speed, and weather description.

## 🚀 Features

- **Real-time Weather Data**: Get current weather information for any location.
- **Location Search**: Search for specific cities to view their weather.
- **Clean UI**: Simple and intuitive user interface with weather icons.
- **Detailed Info**: Displays Temperature, Humidity, Air Speed, and a brief description (e.g., haze, cloudy).
- **Loading Animations**: Uses `flutter_spinkit` for smooth loading states.

## 📱 Download APK (Android)

You can download and install the Android version of Mausam directly using the link below:

[Download Mausam APK](https://github.com/VikashRaj-cmd/Mausam-App/releases/download/v1.0/app-release.apk)

## 🛠️ Built With

- [Flutter](https://flutter.dev/) - The framework used.
- [OpenWeatherMap API](https://openweathermap.org/) - For weather data.
- [http](https://pub.dev/packages/http) - For making API requests.
- [flutter_spinkit](https://pub.dev/packages/flutter_spinkit) - For loading indicators.
- [weather_icons](https://pub.dev/packages/weather_icons) - For weather-specific icons.

## 🏁 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

- Flutter SDK installed.
- An IDE (VS Code or Android Studio).

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/VikashRaj-cmd/Mausam-App.git
   ```

2. **Navigate to the project directory**
   ```bash
   cd Mausam
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📂 Project Structure

```
lib/
├── Activity/
│   ├── home.dart       # Home screen displaying weather info
│   ├── loading.dart    # Loading screen while fetching data
│   └── location.dart   # Screen to search/select location
├── worker/
│   └── worker.dart     # Handles API calls to OpenWeatherMap
└── main.dart           # Entry point of the application
```

## 🔑 API Key Configuration

This project uses OpenWeatherMap. If you want to use your own API key:
1. Sign up at [OpenWeatherMap](https://openweathermap.org/).
2. Get your API Key.
3. Update the `worker.dart` file with your API key.

```dart
// lib/worker/worker.dart
Response response = await get(Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$location&appid=YOUR_API_KEY"));
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
