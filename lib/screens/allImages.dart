import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:welpaper_app/screens/welpaperPage.dart';

class AllImages extends StatefulWidget {
  const AllImages({super.key});

  @override
  State<AllImages> createState() => _AllImagesState();
}

class _AllImagesState extends State<AllImages> {
  @override
  void initState() {
    log("message");
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      child: WelpaperPage(indexCatagory: "allImages"),
    );
  }
}