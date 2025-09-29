import 'package:flutter/material.dart';
import 'in_game_screen.dart';

class StartGameScreen extends StatefulWidget {
  const StartGameScreen({super.key});

  @override
  _StartGameScreenState createState() => _StartGameScreenState();
}

class _StartGameScreenState extends State<StartGameScreen> {
  final List<String> players = [];
  final TextEditingController _controller = TextEditingController();
  final List<Color> avatarColors = [
    Color(0xFFEDB84A), // orange
    Color(0xFF4AB8A7), // teal
    Color(0xFF8ACB88), // green
    Color(0xFFB88AED), // purple
  ];
  String? selectedCourse;
  final List<String> courses = [
    'Parcours A',
    'Parcours B',
    'Parcours C',
  ];

  void _addPlayer() {
    final name = _controller.text.trim();
    if (name.isNotEmpty && !players.contains(name)) {
      setState(() {
        players.add(name);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF174C3A),
      appBar: AppBar(
        backgroundColor: Color(0xFF174C3A),
        elevation: 0,
        title: Text('Start Game'),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFE8F5E9),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown for course selection
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCourse,
                    hint: Text('Pley k a Course'),
                    items: courses.map((course) {
                      return DropdownMenuItem(
                        value: course,
                        child: Text(course),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCourse = value;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text('Players', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              // Player list
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    ...players.asMap().entries.map((entry) {
                      int idx = entry.key;
                      String name = entry.value;
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: avatarColors[idx % avatarColors.length],
                          child: Text(name.isNotEmpty ? name[0].toUpperCase() : '?', style: TextStyle(color: Colors.white)),
                        ),
                        title: Text(name),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              players.removeAt(idx);
                            });
                          },
                        ),
                      );
                    }),
                    // Add player row
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xFFB8B8B8),
                            child: Icon(Icons.person_add, color: Colors.white),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              decoration: InputDecoration(
                                hintText: 'Add player',
                                border: InputBorder.none,
                              ),
                              onSubmitted: (_) => _addPlayer(),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.add_circle, color: Color(0xFF174C3A)),
                            onPressed: _addPlayer,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              // Start Game button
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
                  onPressed: (players.isNotEmpty && selectedCourse != null)
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => InGameScreen(
                                holeName: 'Hole 1',
                                par: 3,
                                distance: 150,
                              ),
                            ),
                          );
                        }
                      : null,
                  child: Text('Start Game', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
