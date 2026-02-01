import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:wallpaper_manager_plus/wallpaper_manager_plus.dart';
import 'dart:io';

void HomeScreen(imageUrl, context) async {
  try {
    const snackBar = SnackBar(
      content: Row(
        spacing: 10,
        children: [
          SizedBox(height: 20, width: 20, child: CircularProgressIndicator()),
          Text(
            "Processing...",
            style: TextStyle(
              fontSize: 15,
              shadows: [
                BoxShadow(
                  color: const Color.fromARGB(37, 158, 158, 158),
                  offset: Offset(0, 0),
                  blurRadius: 5,
                ),
              ],
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      padding: EdgeInsets.all(15),
      backgroundColor: Color.fromRGBO(35, 42, 67, 1),
      animation: AlwaysStoppedAnimation(10),
      duration: Duration(minutes: 5),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    File file = await DefaultCacheManager().getSingleFile(imageUrl);
    await WallpaperManagerPlus().setWallpaper(
      file,
      WallpaperManagerPlus.homeScreen,
    );
    ScaffoldMessenger.of(context).clearSnackBars();
  } catch (e) {
    print('Error: $e');
  }
}

void LockScreen(imageUrl, context) async {
  try {
    const snackBar = SnackBar(
      content: Row(
        spacing: 10,
        children: [
          SizedBox(height: 20, width: 20, child: CircularProgressIndicator()),
          Text(
            "Processing...",
            style: TextStyle(
              fontSize: 15,
              shadows: [
                BoxShadow(
                  color: const Color.fromARGB(37, 158, 158, 158),
                  offset: Offset(0, 0),
                  blurRadius: 5,
                ),
              ],
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      padding: EdgeInsets.all(15),
      backgroundColor: Color.fromRGBO(35, 42, 67, 1),
      animation: AlwaysStoppedAnimation(10),
      duration: Duration(minutes: 5),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    File file = await DefaultCacheManager().getSingleFile(imageUrl);

    await WallpaperManagerPlus().setWallpaper(
      file,
      WallpaperManagerPlus.lockScreen,
    );
    ScaffoldMessenger.of(context).clearSnackBars();
  } catch (e) {
    print('Error: $e');
  }
}

void BothScreen(imageUrl, context) async {
  try {
    const snackBar = SnackBar(
      content: Row(
        spacing: 10,
        children: [
          SizedBox(height: 20, width: 20, child: CircularProgressIndicator()),
          Text(
            "Processing...",
            style: TextStyle(
              fontSize: 15,
              shadows: [
                BoxShadow(
                  color: const Color.fromARGB(37, 158, 158, 158),
                  offset: Offset(0, 0),
                  blurRadius: 5,
                ),
              ],
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      padding: EdgeInsets.all(15),
      backgroundColor: Color.fromRGBO(35, 42, 67, 1),
      animation: AlwaysStoppedAnimation(10),
      duration: Duration(minutes: 5),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    File file = await DefaultCacheManager().getSingleFile(imageUrl);

    await WallpaperManagerPlus().setWallpaper(
      file,
      WallpaperManagerPlus.bothScreens,
    );
    ScaffoldMessenger.of(context).clearSnackBars();
  } catch (e) {
    print('Error: $e');
  }
}
