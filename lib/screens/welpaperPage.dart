import 'package:flutter/material.dart';
import 'package:welpaper_app/auth/imagesApi/imageApi.dart';
import 'package:welpaper_app/screens/loader.dart';
import 'package:welpaper_app/widgets/setWealpaper.dart';

class WelpaperPage extends StatefulWidget {
  final String indexCatagory;
  const WelpaperPage({super.key, required this.indexCatagory});
  @override
  State<WelpaperPage> createState() => _WelpaperPageState();
}

class _WelpaperPageState extends State<WelpaperPage> {
  List apiData = [];
  bool loader = true;
  @override
  void initState() {
    callApi();
    // TODO: implement initState
    super.initState();
  }

  void callApi() async {
    apiData = await fetchApiData(context, widget.indexCatagory);
    setState(() {
      loader = false;
    });
    // log(apiData.toString());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
      appBar: widget.indexCatagory != "allImages"
          ? AppBar(
              backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
              foregroundColor: Colors.white,
              titleSpacing: 0,
              title: Text(widget.indexCatagory),
            )
          : null,
      body: loader
          ? Center(child: Loader())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: GridView.builder(
                itemCount: apiData.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) {
                  final data = apiData[index];
                  // log("${data.url}");
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return SetWealpaper(imageUrl: data.url);
                          },
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(37, 158, 158, 158),
                            offset: Offset(0, 0),
                            blurRadius: 3,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: NetworkImage(data.url),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          data.alt,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
