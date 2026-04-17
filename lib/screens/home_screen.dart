import 'package:flutter/material.dart';
import 'weather_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();

  final List<Map<String, dynamic>> cities = [
    {"name": "Hà Nội", "weather": "Nhiều mây", "temp": 28},
    {"name": "Hồ Chí Minh", "weather": "Nắng", "temp": 34},
    {"name": "Đà Nẵng", "weather": "Mưa", "temp": 30},
    {"name": "Huế", "weather": "Giông", "temp": 27},
  ];

  List<Map<String, dynamic>> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = cities;
  }

  void search(String value) {
    setState(() {
      filtered = cities
          .where((c) =>
          c['name'].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  void goWithNamedRoute(Map<String, dynamic> city) {
    Navigator.pushNamed(
      context,
      '/weather',
      arguments: city,
    );
  }

  void goWithMaterialRoute(Map<String, dynamic> city) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WeatherScreen(city: city),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              onChanged: search,
              decoration: const InputDecoration(
                labelText: "Nhập tỉnh",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final city = filtered[index];

                  return Card(
                    child: ListTile(
                      title: Text(city['name']),
                      subtitle: Text(city['weather']),

                      onTap: () => goWithNamedRoute(city),

                      trailing: IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () => goWithMaterialRoute(city),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}