import 'package:flutter/material.dart';

import '../widgets/category_list_widget.dart';
import '../widgets/list_title_view_widget.dart';
import '../widgets/product_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 19, right: 24, top: 29),
          child: Column(
            children: [
              //   category title
              ListTitleViewWidget(title: "Shope by Category"),
              SizedBox(height: 13),
              //   category card list
              CategoryListWidget(),
              SizedBox(height: 35),
              ListTitleViewWidget(title: "Recommended"),
              SizedBox(height: 26),
              //   product card list
              ProductListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
