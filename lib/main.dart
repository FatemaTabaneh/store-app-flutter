import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:store_app/screens/homePage.dart';
import 'package:store_app/screens/screenPage.dart';
import 'package:store_app/screens/shopping_card.dart';
import 'package:store_app/screens/showProduct.dart';
import 'package:store_app/screens/updateProduct.dart';
import 'package:store_app/services/updata_product.dart';

void  main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomePage.id: (context)=> HomePage(),
        ShoppingCard.id:(context)=>ShoppingCard(),
        Updateproduct.id:(context)=>Updateproduct(),
        PageSpace.id:(context)=>PageSpace(),
        Showproduct.id:(context)=>Showproduct(),
      },
      initialRoute: HomePage.id,
    );
  }
}
