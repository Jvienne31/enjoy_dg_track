import 'package:flutter/material.dart';

import 'start_game_screen.dart';

void main() => runApp(DiscGolfApp());

class DiscGolfApp extends StatelessWidget {
  const DiscGolfApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Disc Golf',
      theme: ThemeData(
        primaryColor: Colors.green[800],
        fontFamily: 'Montserrat',
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF174C3A),
      appBar: AppBar(
        backgroundColor: Color(0xFF174C3A),
        elevation: 0,
        title: Text('Disc Goif', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(icon: Icon(Icons.settings), onPressed: () {})],
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 24),
          padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          decoration: BoxDecoration(
            color: Color(0xFFF8F6E3),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Bienvenune\nJérôme 👋',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF174C3A),
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StartGameScreen()),
                    );
                  },
                  child: Text('Commencer un prtie', style: TextStyle(fontSize: 18)),
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF174C3A),
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CreateCourseScreen()),
                    );
                  },
                  child: Text('Créer un parcours', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF174C3A),
        selectedItemColor: Color(0xFFF8B84A),
        unselectedItemColor: Color(0xFF174C3A),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Color(0xFFF8B84A)), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.map, color: Color(0xFFF8B84A)), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_golf, color: Color(0xFFF8B84A)), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, color: Color(0xFFF8B84A)), label: ''),
        ],
        currentIndex: 0,
        onTap: (index) {
          // Gérer la navigation
        },
      ),
    );
  }
}
class CreateCourseScreen extends StatefulWidget {
  const CreateCourseScreen({super.key});

  @override
  _CreateCourseScreenState createState() => _CreateCourseScreenState();
}

class _CreateCourseScreenState extends State<CreateCourseScreen> {
  final List<Map<String, dynamic>> holes = [];
  final TextEditingController nameController = TextEditingController();
  int par = 3;
  bool useGPS = true;

  void addHole() {
    setState(() {
      holes.add({
        'name': nameController.text,
        'par': par,
        'gps': useGPS,
      });
      nameController.clear();
      par = 3;
      useGPS = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF174C3A),
      appBar: AppBar(
        backgroundColor: Color(0xFF174C3A),
        elevation: 0,
        title: Text('Create Course', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF8F6E3),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Maquette: carte visuelle
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: Color(0xFF174C3A), size: 28),
                      SizedBox(width: 8),
                      Text('Add Hole', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A), fontSize: 18)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Hole Name',
                        labelStyle: TextStyle(color: Color(0xFF174C3A)),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Text('Par', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(width: 12),
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Color(0xFFF8B84A)),
                          onPressed: () => setState(() => par--),
                        ),
                        Text('$par', style: TextStyle(fontSize: 16)),
                        IconButton(
                          icon: Icon(Icons.add_circle, color: Color(0xFFF8B84A)),
                          onPressed: () => setState(() => par++),
                        ),
                        Spacer(),
                        Text('GPS', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A))),
                        Switch(
                          value: useGPS,
                          onChanged: (val) => setState(() => useGPS = val),
                          activeThumbColor: Color(0xFFF8B84A),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF174C3A),
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: addHole,
                        child: Text('Add Hole', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListView.builder(
                    itemCount: holes.length,
                    itemBuilder: (context, index) {
                      final hole = holes[index];
                      return ListTile(
                        title: Text(hole['name'], style: TextStyle(color: Color(0xFF174C3A))),
                        subtitle: Text('Par ${hole['par']} - GPS: ${hole['gps'] ? "Yes" : "No"}', style: TextStyle(color: Color(0xFF174C3A))),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF174C3A),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {},
                  child: Text('Save Course', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}