import 'package:flutter/material.dart';
import 'package:welpaper_app/screens/allImages.dart';
import 'package:welpaper_app/screens/welpaperPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final caregoryImages = [
    "assets/animal.png",
    "assets/car.png",
    "assets/game.png",
    "assets/flower.png",
    "assets/nature.png",
    "assets/travel.png",
    "assets/robotics.png",
    "assets/waterfalls.png",
  ];
  final caregoryName = [
    "Animals",
    "Cars",
    "Games",
    "Flowers",
    "Natures",
    "Natures",
    "Robotics",
    "Waterfalls",
  ];
  bool chageFlag = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Wealpaper APP",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        bottom: AppBar(
          backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 15,
            children: [
              Expanded(
                child: chageFlag
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromRGBO(35, 42, 67, 1),
                          shadowColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            chageFlag = true;
                          });
                        },
                        child: Row(
                          spacing: 5,
                          children: [
                            Icon(
                              Icons.category_sharp,
                              color: Colors.blue,
                              size: 25,
                            ),
                            Text(
                              "Categoeies",
                              style: TextStyle(
                                fontSize: 17,
                                color: const Color.fromARGB(206, 23, 228, 255),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                    : InkWell(
                        onTap: () {
                          setState(() {
                            chageFlag = true;
                          });
                        },
                        child: Center(
                          child: Text(
                            "Categoeies",
                            style: TextStyle(
                              fontSize: 17,
                              height: 50,
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
              Expanded(
                child: !chageFlag
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromRGBO(35, 42, 67, 1),
                          shadowColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            chageFlag = false;
                          });
                        },
                        child: Row(
                          spacing: 5,
                          children: [
                            Icon(
                              Icons.all_inclusive_sharp,
                              color: Colors.blue,
                              size: 25,
                            ),
                            Text(
                              "All Images",
                              style: TextStyle(
                                fontSize: 17,
                                color: const Color.fromARGB(206, 23, 228, 255),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                    : InkWell(
                        onTap: () {
                          setState(() {
                            chageFlag = false;
                          });
                        },
                        child: Center(
                          child: Text(
                            "All Images",
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
        backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
      ),
      body: chageFlag
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Color.fromRGBO(25, 29, 48, 0.99),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Expanded(
                    child: SizedBox(
                      child: GridView.builder(
                        itemCount: caregoryImages.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return WelpaperPage(
                                      indexCatagory: caregoryName[index],
                                    );
                                  },
                                ),
                              );
                            },
                            child: Stack(
                              children: [
                                Container(color: Colors.transparent),
                                Positioned(
                                  bottom: 0,
                                  child: Container(
                                    height: 120,
                                    width: 160,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromRGBO(50, 59, 95, 0.771),
                                          Color.fromRGBO(36, 53, 120, 0.769),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color.fromRGBO(
                                            25,
                                            29,
                                            48,
                                            0.503,
                                          ),
                                          offset: Offset(0, 0),
                                          blurRadius: 20,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 20,
                                  top: -5,
                                  child: Container(
                                    height: 120,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                          caregoryImages[index],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 20.0,
                                      ),
                                      child: Text(
                                        caregoryName[index],
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            )
          : AllImages(),
    );
  }
}
