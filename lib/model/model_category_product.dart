class ModelCategoryProduct{
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final double rating;
  final String productImage;
  int number;
  double totalPrice;
  ModelCategoryProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.rating,
    required this.productImage,
    this.number = 1,
    this.totalPrice = 0,
  }){
    totalPrice = price * number;
  }
  factory ModelCategoryProduct.fromMap(Map<String , dynamic> json){
    return ModelCategoryProduct(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      price: json["price"],
      thumbnail:json["thumbnail"],
      rating: json["rating"],
      productImage: (json["images"] != null && json["images"].isNotEmpty)
    ? json["images"][0]
    : "",
    number: json["number"] ?? 1,
    totalPrice: json["totalPrice"] ?? (json["price"] * (json["number"] ?? 1)),
    );
  }
  Map<String , dynamic> toMap(){
    return{
      'id':id,
      'title':title,
      'description':description,
      'price':price,
      'thumbnail':thumbnail,
      'rating':rating,
      "number":number,
      "totalPrice": totalPrice,
    };
  }
}