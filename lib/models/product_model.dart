import 'package:flutter/material.dart';

class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int reviews;
  final List<String> imagePaths;
  final String description;
  final List<String> sizes;
  final List<Color> colors;
  final bool isFeatured;
  final bool isNew;
  final String subtitle;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.imagePaths,
    required this.description,
    required this.sizes,
    required this.colors,
    this.isFeatured = false,
    this.isNew = false,
    this.subtitle = '',
  });
}
