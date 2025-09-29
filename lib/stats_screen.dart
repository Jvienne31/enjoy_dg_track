import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> scores = const [
    {'name': 'JérLéme', 'score': 54, 'best': 5},
    {'name': 'Emma', 'score': 60, 'best': 63},
    {'name': 'Lily', 'score': 63, 'best': null},
  ];

  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF174C3A),
      appBar: AppBar(
        backgroundColor: Color(0xFF174C3A),
        elevation: 0,
        title: Text('Stats', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [Icon(Icons.more_vert, color: Color(0xFFF8B84A))],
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
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...scores.map((s) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(s['name'], style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A))),
                        Text('${s['score']}', style: TextStyle(fontSize: 16, color: Color(0xFF174C3A))),
                        if (s['best'] != null)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0xFFF8B84A),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('${s['best']}', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A))),
                          ),
                      ],
                    )),
                  ],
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
                    Text('Sctats', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A))),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Container(width: 24, height: 24, color: Color(0xFFF8B84A)),
                        SizedBox(width: 4),
                        Container(width: 32, height: 32, color: Color(0xFFF8B84A)),
                        SizedBox(width: 4),
                        Container(width: 40, height: 40, color: Color(0xFFF8B84A)),
                        SizedBox(width: 4),
                        Container(width: 24, height: 24, color: Color(0xFFF8B84A)),
                        SizedBox(width: 4),
                        Container(width: 32, height: 32, color: Color(0xFFF8B84A)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(child: Text('Throw Heatmap', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF174C3A)))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
