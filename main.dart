import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Image Carousel App',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
      ),
      home: HomePage(),
    );
  }
}



class HomePage extends StatelessWidget{
  final List ImageUrls=[
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRea4r7xwrhrp3xfDgZTiIczTvSBcQlPvLAlg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZTUX3aCD_w41yoN6OfUVRGifiVNOqKhdZbg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZTUX3aCD_w41yoN6OfUVRGifiVNOqKhdZbg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS32FulUZ5PBfAwehuVRojoJLnKjqH_lLrYhg&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5Hr1r8Ls2Gs01p3L7GveyUP_FhO90rY1P5g&s',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Photo Gallery'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: ImageUrls.length,
              itemBuilder: (context,index) {
                return Container(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      ImageUrls[index],
                      width: 400,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text('Image Gallery',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              )
                ),
              SizedBox(height: 8),
                Text('Swipe Left',
                  style: TextStyle(
                  fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),

            ),
        ],
      ),
    );

  }
}