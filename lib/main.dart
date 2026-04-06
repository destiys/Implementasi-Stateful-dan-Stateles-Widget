import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: MyApp(name: "Teknik Informatika", year: 2026)
    )
  );
}

class MyApp extends StatelessWidget {
  final String name;
  final int year;

  //contructor
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Pertemuan 4")
      ),
      body: NumberScreen(
        
        ),
    );
  }
}

class NumberScreen extends StatefulWidget {
  //state
  @override
  _NumberScreenState createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'Produk Satu';
  String photo = 'https://picsum.photos/200';
  int qty = 0;
  int price = 200000;
  int get total => price * qty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        Image.network(
                          photo,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          'Rp. $total',
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                        IconButton(
                          icon:  Icon(Icons.remove),
                          onPressed: () {
                            if (qty >  0)
                            setState(() {
                              qty--;
                            });
                          },
                        ),
                        Text(qty.toString()),
                        IconButton(
                          icon:  Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              qty++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
