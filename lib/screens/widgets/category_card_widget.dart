import 'package:flutter/material.dart';

class CategoryCardWidget extends StatelessWidget {
  final String title;

  const CategoryCardWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: const Color(0xEF7AF97A)),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 8,
                  bottom: 10,
                  left: 18,
                  right: 17,
                ),
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://dummyjson.com/image/150"),
                      fit: BoxFit.cover,
                    ),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14.27,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
