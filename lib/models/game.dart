import 'package:geolocator/geolocator.dart';

Future<Position?> getCurrentPosition() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return null;
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return null;
    }
  }
  if (permission == LocationPermission.deniedForever) {
    return null;
  }
  return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
}

class Player {
  final String name;
  Player(this.name);
}

class Throw {
  final double? latitude;
  final double? longitude;
  final double? distance;
  final DateTime timestamp;

  Throw({this.latitude, this.longitude, this.distance, required this.timestamp});
}

class Hole {
  final String name;
  final int par;
  final List<Throw> throws;

  Hole({required this.name, required this.par, List<Throw>? throws}) : throws = throws ?? [];
}

class Game {
  final List<Player> players;
  final List<Hole> holes;
  int currentHoleIndex;

  Game({required this.players, required this.holes, this.currentHoleIndex = 0});

  Hole get currentHole => holes[currentHoleIndex];

  void addThrow(Player player, Throw throwData) {
    // Ajoute le lancer au trou courant
    currentHole.throws.add(throwData);
  }

  void nextHole() {
    if (currentHoleIndex < holes.length - 1) {
      currentHoleIndex++;
    }
  }
}
