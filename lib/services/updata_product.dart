import 'package:store_app/models/products_model.dart';
import '../helper/api.dart';

class UpdateProduct {
  Future<ProductsModel> update({
    required String id,
    required String title,
    required String price,
    required String dsc,
    required String image,
    required String category,
  }) async {
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        'title': title,
        'price': price,
        'description': dsc,
        'image': image,
        'category': category,
      },
      token: '',
    );
    return ProductsModel.fromJson(data);
  }
}
