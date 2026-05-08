import 'package:ecommerce/screens/widgets/product_card_widget.dart';
import 'package:flutter/material.dart';

import '../home/home_controller.dart';
import '../product_detail/product_detail_screen.dart';

class ProductListWidget extends StatefulWidget {
  const ProductListWidget({super.key});

  @override
  State<ProductListWidget> createState() => _ProductListWidgetState();
}

class _ProductListWidgetState extends State<ProductListWidget> {
  bool isLoading = true;
  List products = [];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      final loadedProducts = await HomeController.getProductList();
      setState(() {
        products = loadedProducts;
        isLoading = false;
      });
    } catch (e) {
      print('Error $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : SizedBox(
            height: 800,
            child: GridView.builder(
              itemBuilder: (context, index) => InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailScreen(
                        id: products[index]['id'].toString(),
                      ),
                    ),
                  );
                },
                child: ProductCardWidget(
                  title: products[index]['title'],
                  price: products[index]['price'],
                  thumb: products[index]['thumbnail'],
                  id: products[index]['id'],
                ),
              ),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 22,
                mainAxisSpacing: 19,
              ),
            ),
          );
  }
}
