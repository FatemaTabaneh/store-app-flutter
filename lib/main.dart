import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/screens/favoritePage.dart';
import 'package:store_app/screens/homePage.dart';
import 'package:store_app/screens/shopping_card.dart';
import 'package:store_app/screens/showProduct.dart';
import 'package:store_app/screens/updateProduct.dart';
import 'package:store_app/providers/favoriteProvider.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => favorite_provider()),
      ],
      child: MyApp(),
    ),
  );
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
        Showproduct.id:(context)=>Showproduct(),
        Favoritepage.id:(context)=>Favoritepage()
      },
      initialRoute: HomePage.id,
    );
  }
}
