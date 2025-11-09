import 'dart:convert';

import 'package:http/http.dart';
import 'package:store_app/models/products_model.dart';

import '../helper/api.dart';

class GetCategorie {
  Future<List<ProductsModel>> getCategorie({
    required String categoryName,
  }) async {
    List<dynamic> data = await Api().get(url:'https://fakestoreapi.com/products/category/$categoryName');
      List<ProductsModel> listData = [];
      for (int i = 0; i < data.length; i++) {
        listData.add(ProductsModel.fromJson(data[i]));
      }
      return listData;

  }
}
