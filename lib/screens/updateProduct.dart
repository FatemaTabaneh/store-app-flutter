import 'package:flutter/material.dart';
import 'package:store_app/models/products_model.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../services/updata_product.dart';
import '../wigets/TextField.dart';

class Updateproduct extends StatefulWidget {
  static String id = 'Updateproduct';

  @override
  State<Updateproduct> createState() => _UpdateproductState();
}

class _UpdateproductState extends State<Updateproduct> {
  String? ProductName, desc, image;

  int? price;

  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    ProductsModel product =
        ModalRoute.of(context)!.settings.arguments as ProductsModel;
    return ModalProgressHUD(
      inAsyncCall:isLoading,
      child: Scaffold(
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
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 60),
                text_field(
                  text: 'product name',
                  onchange: (data) {
                    ProductName = data;

                  },
      
                ),
                text_field(
                  text: 'description',
                  onchange: (data) {
                    desc = data;
                  },
                ),
                text_field(
                  text: 'price',
                  onchange: (data) {
                    price = int.parse(data);
                  },
                  input: TextInputType.number,
                ),
                text_field(
                  text: 'image',
                  onchange: (data) {
                    image = data;
                  },
                ),
                SizedBox(height: 50),
                GestureDetector(
                  onTap: () async{
                    isLoading=true;
                    setState(() {
                    });
                    try{
                     await updateMethod(product);
                     showDialog(
                       context: context,
                       builder: (context) {
                         return AlertDialog(
                           title: Text('information'),
                           content: Text('the Product is update'),
                           actions: [
                             TextButton(
                               onPressed: () {
                                 Navigator.pop(context);
                               },
                               child: Text('OK'),
                             ),
                           ],
                         );
                       },
                     );

                    }catch (e){
                      print(e.toString());
                    }
                    isLoading=false;
                    setState(() {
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
        ),
      ),
    );
  }

  Future<void> updateMethod(ProductsModel product) async{
    await UpdateProductService().update(
      title: ProductName ==null ? product.title : ProductName!,
      price: price == null ? product.price.toString() : price.toString() ,
      dsc: desc==null ? product.description : desc!,
      id: product.id,
      image: image==null ? product.image: image!,
      category: '',
    );
  }
}
