import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    Widget titleSelection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(

                    'Wisata Gunung Raung di Jawa Timur',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  'Banyuwangi, Indonesia',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                Icon(
                  Icons.star,
                  color: Colors.red,
                ),
                const Text("41")
              ],
            ),
          )
        ],
      ),
    );
    Color color = Theme.of(context).primaryColor;

    Column _buildButtonColumn( Color color, IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: color
              ),
            ),
          ),
        ],
      );
    }
      
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    Widget textsection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Gunung Raung adalah gunung berapi aktif setinggi 3.344 mdpl di Jawa Timur, berbatasan antara Bondowoso, Banyuwangi, dan Jember.'
        'Terkenal dengan jalur pendakian yang menantang, pemandangan spektakuler dari puncak,'
        'Adelia Fioren Zety_362458302124.',
        softWrap: true,
      ),
    );

    return MaterialApp(
      title: 'Flutter layout: Adelia Fioren Zety_362458302124',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter layout demo'),
        ),
        body: Column(
          children: [
            Image.asset(
              'asset/raung.jpg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSelection,
            buttonSection,
            textsection,
          ],
        ),
      ),
    );
  }
}
