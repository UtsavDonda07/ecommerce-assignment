import 'package:flutter/material.dart';

import '../home/home_controller.dart';
import 'category_card_widget.dart';

class CategoryListWidget extends StatefulWidget {
  const CategoryListWidget({super.key});

  @override
  State<CategoryListWidget> createState() => _CategoryListWidgetState();
}

class _CategoryListWidgetState extends State<CategoryListWidget> {
  bool isLoading = true;
  List<String> categories = [];

  @override
  void initState() {
    loadCategory();
    super.initState();
  }

  Future<void> loadCategory() async {
    try {
      final data = await HomeController.getCategoryList();
      setState(() {
        print(categories);
        categories = data;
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
            height: 110,
            child: ListView.builder(
              itemBuilder: (context, index) =>
                  CategoryCardWidget(title: categories[index]),
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
            ),
          );
  }
}
