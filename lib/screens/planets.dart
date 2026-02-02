import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

// ignore: must_be_immutable
class PlanetDetailScreen extends StatelessWidget {
  final String planetName;

  PlanetDetailScreen({super.key, required this.planetName});

  Map<String, Map<String, String>> planetData = {
    "Sun": {
      "model": "assets/3D/sun.glb",
      "image": "assets/img/sun.png",
      "title": "Our Solar System's Star",
      "about":
          "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
      "distance": "0",
      "lengthOfDay": "0",
      "orbitalPeriod": "0",
      "radius": "695700",
      "mass": "1.989 × 10³⁰",
      "gravity": "274",
      "surfaceArea": "6.09 × 10¹²",
    },
    "Mercury": {
      "model": "assets/3D/mercury_natural_color.glb",
      "image": "assets/img/mercury.png",
      "title": "The Closest Planet",
      "about":
          "Mercury is the smallest planet in the Solar System and closest to the Sun. It has a rocky surface and almost no atmosphere.",
      "distance": "57,900,000",
      "lengthOfDay": "1407.6",
      "orbitalPeriod": "0.24",
      "radius": "2439.7",
      "mass": "3.285 × 10²³",
      "gravity": "3.7",
      "surfaceArea": "7.48 × 10⁷",
    },
    "Venus": {
      "model": "assets/3D/venus.glb",
      "image": "assets/img/venus.png",
      "title": "Earth's Toxic Twin",
      "about":
          "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",
      "distance": "108,200,000",
      "lengthOfDay": "5832.5",
      "orbitalPeriod": "0.62",
      "radius": "6051.8",
      "mass": "4.867 × 10²⁴",
      "gravity": "8.87",
      "surfaceArea": "4.60 × 10⁸",
    },
    "Earth": {
      "model": "assets/3D/earth.glb",
      "image": "assets/img/earth 1.png",
      "title": "Our Blue Marble",
      "about":
          "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
      "distance": "149,598,026",
      "lengthOfDay": "23.93",
      "orbitalPeriod": "1",
      "radius": "6371",
      "mass": "5.972 × 10²⁴",
      "gravity": "9.81",
      "surfaceArea": "5.10 × 10⁸",
    },
    "Mars": {
      "model": "assets/3D/mars.glb",
      "image": "assets/img/mars.png",
      "title": "The Red Planet",
      "about":
          "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",
      "distance": "227,940,000",
      "lengthOfDay": "24.6",
      "orbitalPeriod": "1.88",
      "radius": "3389.5",
      "mass": "6.39 × 10²³",
      "gravity": "3.71",
      "surfaceArea": "1.44 × 10⁸",
    },
    "Jupiter": {
      "model": "assets/3D/jupiter.glb",
      "image": "assets/img/jupiter.png",
      "title": "The Gas Giant",
      "about":
          "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.",
      "distance": "778,330,000",
      "lengthOfDay": "9.93",
      "orbitalPeriod": "11.86",
      "radius": "69911",
      "mass": "1.898 × 10²⁷",
      "gravity": "24.79",
      "surfaceArea": "6.14 × 10¹⁰",
    },
    "Saturn": {
      "model": "assets/3D/saturn.glb",
      "image": "assets/img/saturn.png",
      "title": "The Ringed Beauty",
      "about":
          "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",
      "distance": "1,429,400,000",
      "lengthOfDay": "10.7",
      "orbitalPeriod": "29.46",
      "radius": "58232",
      "mass": "5.683 × 10²⁶",
      "gravity": "10.44",
      "surfaceArea": "4.27 × 10¹⁰",
    },
    "Uranus": {
      "model": "assets/3D/uranus.glb",
      "image": "assets/img/uranus.png",
      "title": "The Tilted Planet",
      "about":
          "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",
      "distance": "2,870,990,000",
      "lengthOfDay": "17.2",
      "orbitalPeriod": "84.01",
      "radius": "25362",
      "mass": "8.681 × 10²⁵",
      "gravity": "8.69",
      "surfaceArea": "8.083 × 10⁹",
    },
    "Neptune": {
      "model": "assets/3D/neptune.glb",
      "image": "assets/img/neptune.png",
      "title": "The Distant World",
      "about":
          "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.",
      "distance": "4,495,100,000",
      "lengthOfDay": "16.1",
      "orbitalPeriod": "164.8",
      "radius": "24622",
      "mass": "1.024 × 10²⁶",
      "gravity": "11.15",
      "surfaceArea": "7.618 × 10⁹",
    },
  };

  @override
  Widget build(BuildContext context) {
    final planet = planetData[planetName]!;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/img/Rectangle 4.png",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          planetName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 20,
                    child: CircleAvatar(
                      backgroundColor: Color(0xffEE403D),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 155,
                    left: 20,
                    child: Text(
                      "$planetName: ${planet["title"]}",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            SizedBox(
              height: 300,
              child: planet.containsKey("model")
                  ? Flutter3DViewer(src: planet["model"]!)
                  : Image.asset(planet["image"]!, width: 250, height: 250),
            ),

            SizedBox(height: 20),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    planet["about"]!,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Distance from Sun (km) : ${planet["distance"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Length of Day (hours) : ${planet["lengthOfDay"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Orbital Period (Earth years) : ${planet["orbitalPeriod"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Radius (km) : ${planet["radius"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Mass (kg) : ${planet["mass"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Gravity (m/s²) : ${planet["gravity"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "Surface Area (km²) : ${planet["surfaceArea"]}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


































































































































































































































// import 'package:flutter/material.dart';
// import 'package:flutter_3d_controller/flutter_3d_controller.dart';

// class PlanetDetailScreen extends StatelessWidget {
//   final String planetName;

//   PlanetDetailScreen({super.key, required this.planetName});

//   final Map<String, Map<String, String>> planetData = {
//     "Sun": {
//       "image": "assets/img/sun.png",
//       "title": "The Solar System",
//       "about":
//           "The Sun is the star at the center of the Solar System. It is a nearly perfect sphere of hot plasma, and its gravity holds the planets in orbit around it.",
//       "distance": "0",
//       "lengthOfDay": "609.12",
//       "orbitalPeriod": "0",
//       "radius": "696340",
//       "mass": "1.989 × 10³⁰",
//       "gravity": "274",
//       "surfaceArea": "6.09 × 10¹²",
//     },
//     "Mercury": {
//       "image": "assets/img/mercury.png",
//       "title": "The Swift Planet",
//       "about":
//           "Mercury is the smallest planet in the Solar System and closest to the Sun.",
//       "distance": "57,900,000",
//       "lengthOfDay": "1407.6",
//       "orbitalPeriod": "0.24",
//       "radius": "2439.7",
//       "mass": "3.285 × 10²³",
//       "gravity": "3.7",
//       "surfaceArea": "7.48 × 10⁷",
//     },
//     "Earth": {
//       "model": "assets/3D/earth.glb",
//       "title": "Our Blue Marble",
//       "about": "Earth is the only known planet that supports life.",
//       "distance": "149,598,026",
//       "lengthOfDay": "23.93",
//       "orbitalPeriod": "1",
//       "radius": "6371",
//       "mass": "5.972 × 10²⁴",
//       "gravity": "9.81",
//       "surfaceArea": "5.10 × 10⁸",
//     },
//   };

//   @override
//   Widget build(BuildContext context) {
//     final planet = planetData[planetName]!;

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             /// HEADER
//             SizedBox(
//               height: 200,
//               child: Stack(
//                 children: [
//                   Image.asset(
//                     "assets/img/Rectangle 4.png",
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                   Positioned(
//                     top: 40,
//                     left: 20,
//                     child: CircleAvatar(
//                       backgroundColor: Color(0xffEE403D),
//                       child: IconButton(
//                         icon: Icon(Icons.arrow_back, color: Colors.white),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 20,
//                     left: 20,
//                     child: Text(
//                       "$planetName: ${planet["title"]}",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 20),

            // SizedBox(
            //   height: 300,
            //   child: planet.containsKey("model")
            //       ? Flutter3DViewer(
            //           src: planet["model"]!,
            //           // backgroundColor: Colors.black,
            //           // autoRotate: true,
            //           // cameraZoom: 5.0,
            //         )
            //       : Image.asset(planet["image"]!, width: 250, height: 250),
            // ),

//             SizedBox(height: 30),

//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "About",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     planet["about"]!,
//                     style: TextStyle(color: Colors.white70, fontSize: 14),
//                   ),
//                   SizedBox(height: 20),
//                   infoText("Distance from Sun", planet["distance"]!),
//                   infoText("Length of Day", planet["lengthOfDay"]!),
//                   infoText("Orbital Period", planet["orbitalPeriod"]!),
//                   infoText("Radius", planet["radius"]!),
//                   infoText("Mass", planet["mass"]!),
//                   infoText("Gravity", planet["gravity"]!),
//                   infoText("Surface Area", planet["surfaceArea"]!),
//                   SizedBox(height: 40),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget infoText(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Text(
//         "$title : $value",
//         style: TextStyle(color: Colors.white, fontSize: 16),
//       ),
//     );
//   }
// }
