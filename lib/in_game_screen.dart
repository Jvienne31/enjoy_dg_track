import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
// Google Maps pour mobile/desktop
// flutter_map pour web
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlng;
import 'models/game.dart';

class InGameScreen extends StatefulWidget {
  final String holeName;
  final int par;
  final int distance;

  const InGameScreen({
    super.key,
    this.holeName = 'Hole 5',
    this.par = 4,
    this.distance = 150,
  });

  @override
  State<InGameScreen> createState() => _InGameScreenState();
}

class _InGameScreenState extends State<InGameScreen> {
  latlng.LatLng? teePosition;
  int penalty = 0;
  final mapController = MapController();
  List<Map<String, dynamic>> throws = [];
  bool loading = false;
  latlng.LatLng? currentPosition;

  @override
  void initState() {
    super.initState();
    _requestAndSetCurrentPosition();
  }

  Future<void> _requestAndSetCurrentPosition() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permission GPS refusée définitivement.')),
      );
      return;
    }
    Position? pos = await getCurrentPosition();
    if (pos != null) {
      setState(() {
        currentPosition = latlng.LatLng(pos.latitude, pos.longitude);
      });
      // Auto-zoom sur la position
      mapController.move(currentPosition!, 16);
    }
  }

  Widget buildMapWidget() {
    // Dernière position connue
    double lat = throws.isNotEmpty ? throws.last['latitude'] ?? 48.8584 : 48.8584;
    double lng = throws.isNotEmpty ? throws.last['longitude'] ?? 2.2945 : 2.2945;
    // flutter_map pour toutes plateformes
    return FlutterMap(
      options: MapOptions(
        initialCenter: latlng.LatLng(lat, lng),
        initialZoom: 16,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://services.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
          userAgentPackageName: 'enjoy_dg_track',
        ),
        MarkerLayer(
          markers: throws.map((t) => Marker(
            point: latlng.LatLng(t['latitude'] ?? 0, t['longitude'] ?? 0),
            width: 40,
            height: 40,
            child: Icon(Icons.location_on, color: Color(0xFFF8B84A), size: 32),
          )).toList(),
        ),
      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF174C3A),
      appBar: AppBar(
        backgroundColor: Color(0xFF174C3A),
        elevation: 0,
        title: Text('Jolemre', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF8F6E3),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 320,
                  decoration: BoxDecoration(
                    color: Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: FlutterMap(
                      mapController: mapController,
                      options: MapOptions(
                        initialCenter: currentPosition ?? latlng.LatLng(
                          throws.isNotEmpty ? throws.last['latitude'] ?? 48.8584 : 48.8584,
                          throws.isNotEmpty ? throws.last['longitude'] ?? 2.2945 : 2.2945,
                        ),
                        initialZoom: 16,
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: 'https://services.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                          userAgentPackageName: 'enjoy_dg_track',
                        ),
                        MarkerLayer(
                          markers: [
                            if (currentPosition != null)
                              Marker(
                                point: currentPosition!,
                                width: 40,
                                height: 40,
                                child: Icon(Icons.my_location, color: Colors.blue, size: 32),
                              ),
                            ...throws.map((t) {
                              Color color;
                              IconData icon;
                              switch (t['situation']) {
                                case 'safe':
                                  color = Colors.green;
                                  icon = Icons.circle;
                                  break;
                                case 'proche':
                                  color = Colors.orange;
                                  icon = Icons.adjust;
                                  break;
                                case 'corbeille':
                                  color = Colors.purple;
                                  icon = Icons.flag;
                                  break;
                                case 'ob':
                                  color = Colors.red;
                                  icon = Icons.close;
                                  break;
                                case 'hasard':
                                  color = Colors.yellow;
                                  icon = Icons.warning;
                                  break;
                                default:
                                  color = Color(0xFFF8B84A);
                                  icon = Icons.location_on;
                              }
                              return Marker(
                                point: latlng.LatLng(t['latitude'] ?? 0, t['longitude'] ?? 0),
                                width: 40,
                                height: 40,
                                child: Icon(icon, color: color, size: 32),
                              );
                            }).toList(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                teePosition == null
                  ? SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: loading ? null : () async {
                          Position? pos = await getCurrentPosition();
                          if (pos != null) {
                            setState(() {
                              teePosition = latlng.LatLng(pos.latitude, pos.longitude);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Tee enregistré !')),
                            );
                          }
                        },
                        child: Text('Enregistrer le tee', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    )
                  : SizedBox.shrink(),
                teePosition != null
                  ? SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF8B84A),
                          foregroundColor: Color(0xFF174C3A),
                          padding: EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: loading ? null : () async {
                          Position? pos = await getCurrentPosition();
                          if (pos != null) {
                            String? result = await showDialog<String>(
                              context: context,
                              builder: (ctx) {
                                return AlertDialog(
                                  title: Text('Situation du disc'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(ctx).pop('safe');
                                        },
                                        child: Text('Safe'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(ctx).pop('proche');
                                        },
                                        child: Text('Proche de la corbeille'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(ctx).pop('corbeille');
                                        },
                                        child: Text('Dans la corbeille (fin du trou)'),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                        onPressed: () {
                                          Navigator.of(ctx).pop('ob');
                                        },
                                        child: Text('OB (hors limite, +1 coup)'),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                                        onPressed: () {
                                          Navigator.of(ctx).pop('hasard');
                                        },
                                        child: Text('Hasard (+1 coup)'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                            setState(() {
                              currentPosition = latlng.LatLng(pos.latitude, pos.longitude);
                              double? distance;
                              if (throws.isNotEmpty) {
                                final last = throws.last;
                                distance = latlng.Distance().as(
                                  latlng.LengthUnit.Meter,
                                  latlng.LatLng(last['latitude'], last['longitude']),
                                  latlng.LatLng(pos.latitude, pos.longitude),
                                );
                              }
                              throws.add({
                                'latitude': pos.latitude,
                                'longitude': pos.longitude,
                                'timestamp': DateTime.now(),
                                'situation': result,
                                'distance': distance,
                              });
                              if (result == 'ob' || result == 'hasard') penalty++;
                              if (result == 'corbeille') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Trou terminé !')),
                                );
                              }
                            });
                          }
                        },
                        child: loading
                            ? SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Color(0xFF174C3A), strokeWidth: 2))
                            : Text('Enregistrer la position du disc', style: TextStyle(fontSize: 18, color: Color(0xFF174C3A), fontWeight: FontWeight.bold)),
                      ),
                    )
                  : SizedBox.shrink(),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // ... logique pour trou précédent ...
                      },
                      child: Text('Trou précédent'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // ... logique pour trou suivant ...
                      },
                      child: Text('Trou suivant'),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Trou : ${widget.holeName}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text('Par : ${widget.par}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text('Score : ${throws.length + penalty}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
                SizedBox(height: 12),
                Text('Lancers enregistrés :', style: TextStyle(fontWeight: FontWeight.bold)),
                (teePosition != null && throws.isNotEmpty)
                  ? ListTile(
                      title: Text('Distance tee → 1er lancer'),
                      subtitle: Text(
                        '${latlng.Distance().as(
                          latlng.LengthUnit.Meter,
                          teePosition!,
                          latlng.LatLng(throws.first['latitude'], throws.first['longitude']),
                        ).toStringAsFixed(1)} m'
                      ),
                    )
                  : SizedBox.shrink(),
                ...throws.asMap().entries.map((entry) {
                  final i = entry.key;
                  final t = entry.value;
                  String situationLabel;
                  switch (t['situation']) {
                    case 'safe': situationLabel = 'Safe'; break;
                    case 'proche': situationLabel = 'Proche corbeille'; break;
                    case 'corbeille': situationLabel = 'Corbeille'; break;
                    case 'ob': situationLabel = 'OB (+1)'; break;
                    case 'hasard': situationLabel = 'Hasard (+1)'; break;
                    default: situationLabel = '';
                  }
                  return ListTile(
                    title: Text('Lancer ${i + 1}'),
                    subtitle: Text('${situationLabel}${t['distance'] != null ? ' | ${t['distance'].toStringAsFixed(1)} m' : ''}'),
                    trailing: Text('${(t['timestamp'] as DateTime).hour}:${(t['timestamp'] as DateTime).minute.toString().padLeft(2, '0')}'),
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
