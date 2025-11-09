import 'package:flutter/material.dart';

class Showproduct extends StatelessWidget {
  static String id = 'Showproduct';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(200),
                bottomLeft: Radius.circular(200),
              ),
            ),
          ),
          Positioned(
            right: 100,
            top: 100,
            child: Center(
              child: Image.network(
                'https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_t.png',
                height: 300,
                width: 200,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
