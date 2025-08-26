import 'package:flutter/material.dart';

class explore extends StatefulWidget {
  @override
  _exploreState createState() => _exploreState();
}

class _exploreState extends State<explore> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.brown,
    Colors.limeAccent,
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context); 
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextFormField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[350],
              labelText: 'search store',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: GridView.builder(
              padding: EdgeInsets.all(15),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1,
              ),
              itemCount: colors.length,
              itemBuilder: (context, index) {
                return Card(
                  color: colors[index],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.lightGreen, width: 2),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Image.asset(
                        'assets/download (1).png',
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 40),
                      Text('Fresh Fruits & Vegetables'),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
