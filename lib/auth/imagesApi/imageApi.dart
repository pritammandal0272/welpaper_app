import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:welpaper_app/auth/imagesApi/apiUrl.dart';
import 'package:welpaper_app/model/imageModel.dart';

Future fetchApiData(BuildContext context, indexCatagory) async {
  List data = [];
  final url = "https://api.pexels.com/v1/search?query=$indexCatagory";
  final urlForAllimages =
      "https://api.pexels.com/v1/curated?per_page=80&page=1y";
  var res = await http.get(
    Uri.parse(indexCatagory == "allImages" ? urlForAllimages : url),
    headers: urlApi.header,
  );
  try {
    if (res.statusCode == 200) {
      var deCodeRes = jsonDecode(res.body);
      var resList = deCodeRes["photos"];
      for (var i = 0; i < resList.length; i++) {
        Imagemodel obj = Imagemodel(
          resList[i]["id"],
          resList[i]["alt"],
          resList[i]["src"]["original"],
        );
        data.add(obj);
      }
    } else {
      log("Error");
      return [];
    }
  } catch (err) {
    log("$err");
  }
  return data;
}
