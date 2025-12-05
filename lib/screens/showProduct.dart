import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:store_app/screens/homePage.dart';

import '../models/products_model.dart';

class Showproduct extends StatefulWidget {
  static String id = 'Showproduct';
  @override
  State<Showproduct> createState() => _ShowproductState();
}

class _ShowproductState extends State<Showproduct> {
  bool showMore = false;
  int number = 1;

  @override
  Widget build(BuildContext context) {
    ProductsModel product =
        ModalRoute.of(context)!.settings.arguments as ProductsModel;
    return Scaffold(
      appBar: AppBar(
        title: Text('Product  [ ${product.id} ]'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Stack(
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
                          product.image,
                          height: 300,
                          width: 200,
                        ),
                      ),
                    ),
                  ],
                ),

                //Text((product.id)),
                SizedBox(height: 100),
                Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      product.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ),
                Divider(color: Colors.black, indent: 60, endIndent: 60,thickness: 0.3,),
                SizedBox(height: 10),
                Center(child: Text('RS  '  r'$' '${product.price.toString()}',style: TextStyle(fontSize: 25, color: Color(0xff7D0A0A),fontWeight: FontWeight.bold))),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: RichText(
                    text: TextSpan(
                      text: showMore
                          ? product.description
                          : product.description.substring(0, 90),
                      style: TextStyle(fontSize: 20,color: Colors.black),
                      children: [
                        TextSpan(
                          text: showMore ? '..See less' : '..See more',
                          style: TextStyle(color: Color(0xff7D0A0A),fontWeight: FontWeight.bold),
                          recognizer: TapGestureRecognizer()
                            ..onTap= () {
                              setState(() {
                                showMore = !showMore;
                              });
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 50,
              left: 10,
              right: 10,
              top: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Colors.grey,
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            if (number > 0) {
                              number--;
                            }
                          });
                        },
                        icon: Icon(Icons.remove),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text('$number'),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Colors.grey,
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            number++;
                          });
                        },
                        icon: Icon(Icons.add),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        if (number > 1) {
                          return AlertDialog(
                            title: Text('information'),
                            content: Text('you are added $number product/s to your card'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        } else {
                          return AlertDialog(
                            title: Text('wrong'),
                            content: Text('you are not added any product'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        }
                      },
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Text(
                        'add to Card',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
