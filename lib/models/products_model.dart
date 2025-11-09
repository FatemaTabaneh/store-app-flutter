import 'dart:convert';

class ProductsModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModel rating;

  ProductsModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating
  });
  factory ProductsModel.fromJson(jsonData) {
    return ProductsModel(
      id: (jsonData['id'] as num?)?.toInt()??0,
      title: jsonData['title'],
      price: (jsonData['price'] as num ?)?.toDouble()??0.0,
      description: jsonData['description'],
      image: jsonData['image'],
      rating:RatingModel.formJson(jsonData['rating']),
    );
  }
}
class RatingModel{
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});
  factory RatingModel.formJson(jsonData){
    return RatingModel(
        rate: (jsonData['rate'] as num?)?.toDouble()??0.0,
        count: (jsonData['rate'] as num?)?.toInt()?? 0,
    );
  }
}
