import 'package:flutter/material.dart';
import 'package:store_app/models/products_model.dart';
import 'package:store_app/screens/showProduct.dart';
import 'package:store_app/screens/updateProduct.dart';

class CostumCard extends StatefulWidget {
  final ProductsModel productsModel;
  CostumCard({required this.productsModel});
  @override
  State<CostumCard> createState() => _CostumCardState();
}

class _CostumCardState extends State<CostumCard> {
  bool isSumbit = false;
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(top:10),
      child: InkWell(
        onTap: (){
          Navigator.pushNamed(context, Showproduct.id,arguments:widget.productsModel);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Card(
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.productsModel.title.substring(0,10),
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(r'$' '${widget.productsModel.price.toString()}', style: TextStyle(fontSize: 16)),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                isSumbit = !isSumbit;
                              });
                            },
                            icon: Icon(
                              isSumbit
                                  ? Icons.favorite
                                  : Icons.favorite_border_outlined,
                              color: isSumbit ? Colors.red : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              right: 32,
              top: -50,
              child: Image.network(
                widget.productsModel.image,
                height: 100
                ,width: 100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
