import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

void main() {
  runApp(const SpaceApp());
}

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Space',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class Planet {
  final String name;
  final String image;
  final String model;
  final String distance;
  final String diameter;

  const Planet({
    required this.name,
    required this.image,
    required this.model,
    required this.distance,
    required this.diameter,
  });
}

const List<Planet> planets = [
  Planet(
    name: 'Sun',
    image: 'assets/images/sun.png',
    model: 'assets/models/sun.glb',
    distance: '0 km',
    diameter: '1,392,700 km',
  ),
  Planet(
    name: 'Mercury',
    image: 'assets/images/mercury.png',
    model: 'assets/models/mercury.glb',
    distance: '57.9 million km',
    diameter: '4,879 km',
  ),
  Planet(
    name: 'Venus',
    image: 'assets/images/venus.png',
    model: 'assets/models/venus.glb',
    distance: '108.2 million km',
    diameter: '12,104 km',
  ),
  Planet(
    name: 'Earth',
    image: 'assets/images/earth.png',
    model: 'assets/models/earth.glb',
    distance: '149.6 million km',
    diameter: '12,742 km',
  ),
  Planet(
    name: 'Mars',
    image: 'assets/images/mars.png',
    model: 'assets/models/mars.glb',
    distance: '227.9 million km',
    diameter: '6,779 km',
  ),
  Planet(
    name: 'Jupiter',
    image: 'assets/images/jupiter.png',
    model: 'assets/models/jupiter.glb',
    distance: '778.5 million km',
    diameter: '139,820 km',
  ),
  Planet(
    name: 'Saturn',
    image: 'assets/images/saturn.png',
    model: 'assets/models/saturn.glb',
    distance: '1.4 billion km',
    diameter: '116,460 km',
  ),
  Planet(
    name: 'Uranus',
    image: 'assets/images/uranus.png',
    model: 'assets/models/uranus.glb',
    distance: '2.9 billion km',
    diameter: '50,724 km',
  ),
  Planet(
    name: 'Neptune',
    image: 'assets/images/neptune.png',
    model: 'assets/models/neptune.glb',
    distance: '4.5 billion km',
    diameter: '49,244 km',
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D1B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080D1B),
        title: const Text(
          'SPACE EXPLORER',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: planets.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          final planet = planets[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      PlanetDetailsScreen(planet: planet),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF151D32),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white12,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Image.asset(
                        planet.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.public,
                            color: Colors.white,
                            size: 70,
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      planet.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class PlanetDetailsScreen extends StatelessWidget {
  final Planet planet;

  const PlanetDetailsScreen({
    super.key,
    required this.planet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D1B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080D1B),
        title: Text(
          planet.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 350,
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF151D32),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ModelViewer(
                src: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
                alt: '3D Model Test',
                ar: false,
                autoRotate: true,
                cameraControls: true,
                backgroundColor: const Color(0xFF151D32),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              planet.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            InfoItem(
              title: 'Distance from Sun',
              value: planet.distance,
            ),
            InfoItem(
              title: 'Diameter',
              value: planet.diameter,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  final String title;
  final String value;

  const InfoItem({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF151D32),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}