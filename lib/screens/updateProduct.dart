import 'package:flutter/material.dart';

import '../wigets/TextField.dart';

class Updateproduct extends StatelessWidget {
  static String id = 'Updateproduct';
  String? ProductName,desc,image;
  int? price;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Product', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 60),
            text_field(text: 'product name',onchange: (data){
              ProductName=data;
            },),
            text_field(text: 'description',onchange: (data){desc=data;},),
            text_field(text: 'price',onchange: (data){
              price=int.parse(data);
            },),
            text_field(text: 'image',onchange: (data){
              image=data;
            },),
            SizedBox(height: 50),
            GestureDetector(
              onTap: () {
                showDialog(context: context, builder: (context){
                  return AlertDialog(
                    title: Text('information'),
                    content: Text('the Product is update'),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text('OK'))

                    ],
                  );
                });
              },
              child: Container(
                height: 50,
                width: double.infinity,
                child: Center(
                  child: Text(
                    'Update',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
