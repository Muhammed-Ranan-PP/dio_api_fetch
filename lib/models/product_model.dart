class ProductModel {
  int id;
  String title;
  String description;
  double price;
  double rating;
  int stock;
  String? brand;
  String category;
  String thumbnail;
  ProductModel({
   required this.id,
   required this.title,
   required this.description,
   required this.price,
   required this.rating,
   required this.stock,
   required this.brand,
   required this.category,
   required this.thumbnail
  });
  factory ProductModel.fromJson(Map<String,dynamic>json){
    return ProductModel(
      id: json['id'],
       title: json['title'],
        description: json['description'],
         price: (json['price'] as num).toDouble(),
          rating: (json['rating'] as num).toDouble(),
           stock: json['stock'],
            brand: json['brand'],
             category: json['category'],
              thumbnail: json['thumbnail']);
  }
}