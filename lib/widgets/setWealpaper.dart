
import 'package:flutter/material.dart';
import 'package:welpaper_app/Functions/setImageFunction.dart';

class SetWealpaper extends StatefulWidget {
  final String imageUrl;
  const SetWealpaper({super.key, required this.imageUrl});

  @override
  State<SetWealpaper> createState() => _SetWealpaperState();
}

class _SetWealpaperState extends State<SetWealpaper> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: Text("Set Welpaper"),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10, bottom: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(widget.imageUrl),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(37, 158, 158, 158),
                      offset: Offset(0, 0),
                      blurRadius: 5,
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    backgroundColor: Color.fromRGBO(35, 42, 67, 1),
                    shadowColor: Colors.white,
                  ),
                  onPressed: () async {
                    HomeScreen(widget.imageUrl, context);
                  },

                  child: Text(
                    "Home Screen",
                    style: TextStyle(
                      fontSize: 15,

                      color: const Color.fromARGB(206, 23, 228, 255),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    backgroundColor: Color.fromRGBO(35, 42, 67, 1),
                    shadowColor: Colors.white,
                  ),
                  onPressed: () {
                    LockScreen(widget.imageUrl, context
                    );
                  },

                  child: Text(
                    "Lock Screen",
                    style: TextStyle(
                      fontSize: 15,

                      color: const Color.fromARGB(206, 23, 228, 255),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    backgroundColor: Color.fromRGBO(35, 42, 67, 1),
                    shadowColor: Colors.white,
                  ),
                  onPressed: () {
                    BothScreen(widget.imageUrl, context);
                  },

                  child: Text(
                    "Both Screen",
                    style: TextStyle(
                      fontSize: 15,

                      color: const Color.fromARGB(206, 23, 228, 255),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
