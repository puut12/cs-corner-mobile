// To parse this JSON data, do
//
//     final product = productFromJson(jsonString);

import 'dart:convert';

List<Product> productFromJson(String str) => List<Product>.from(json.decode(str).map((x) => Product.fromJson(x)));

String productToJson(List<Product> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Product {
    String id;
    String name;
    int price;
    String description;
    String? thumbnail;
    String category;
    bool isFeatured;
    String? size;
    int itemsViews;
    int? user;
    String? userUsername;

    Product({
        required this.id,
        required this.name,
        required this.price,
        required this.description,
        this.thumbnail,
        required this.category,
        required this.isFeatured,
        this.size,
        required this.itemsViews,
        this.user,
        this.userUsername,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"].toString(),
        name: json["name"],
        price: json["price"] ?? 0,
        description: json["description"],
        thumbnail: json["thumbnail"]?.toString().trim(),
        category: json["category"],
        isFeatured: json["is_featured"] ?? false,
        size: json["size"],
        itemsViews: json["items_views"] ?? 0,
        user: json["user"],
        userUsername: json["user_username"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "description": description,
        "thumbnail": thumbnail,
        "category": category,
        "is_featured": isFeatured,
        "size": size,
        "items_views": itemsViews,
        "user": user,
        "user_username": userUsername,
    };
}