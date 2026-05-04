import 'package:flutter/foundation.dart';
class CategoryData {
  String id;
  String name;
  String image;

  CategoryData({required this.id, required this.name, required this.image});

  static List<CategoryData> categories = [
    CategoryData(id: "id", name: "General", image: "assets/images/general.png"),
    CategoryData(id: "id", name: "Business", image: "assets/images/business.png"),
    CategoryData(id: "id", name: "Sport", image: "assets/images/sport.png"),
    CategoryData(id: "id", name: "Technology", image: "assets/images/technology.png"),
    CategoryData(id: "id", name: "science", image: "assets/images/science.png"),
    CategoryData(id: "id", name: "Health", image: "assets/images/health.png"),
    CategoryData(id: "id", name: "Entertainment", image: "assets/images/entertainment.png"),
  ];
}