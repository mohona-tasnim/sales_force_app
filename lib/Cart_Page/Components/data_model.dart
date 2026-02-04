class AddedCartItem {
  late int id;
  late String itemCode;
  late String title;
  // late String category;
  late String description;
  late String imageUrl;
  late int quantity;
  late double originalPrice;
  late double discountPrice;
  late int checked;

  AddedCartItem({
    required this.id,
    required this.itemCode,
    required this.title,
    // required this.category,
    required this.description,
    required this.imageUrl,
    required this.quantity,
    required this.originalPrice,
    required this.discountPrice,
    required this.checked,
  });

  AddedCartItem copyWith(
      {int? id,
      String? itemCode,
      String? title,
      // String? category,
      String? description,
      String? imageUrl,
      int? quantity,
      double? discountPrice,
      double? originalPrice,
      int? checked}) {
    return AddedCartItem(
        id: id ?? this.id,
        itemCode: itemCode ?? this.itemCode,
        title: title ?? this.title,
        // category: category ?? this.category,
        description: description ?? this.description,
        imageUrl: imageUrl ?? this.imageUrl,
        quantity: quantity ?? this.quantity,
        originalPrice: originalPrice ?? this.originalPrice,
        discountPrice: discountPrice ?? this.discountPrice,
        checked: checked ?? this.checked);
  }

  AddedCartItem.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    itemCode = json['itemCode'];
    title = json['title'];
    // category = json['category'];
    description = json['description'];
    imageUrl = json['imageUrl'];
    quantity = json['quantity'];
    originalPrice = json['originalPrice'];
    discountPrice = json['discountPrice'];
    checked = json['checked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['itemCode'] = itemCode;
    data['title'] = title;
    // data['category'] = category;
    data['description'] = description;
    data['imageUrl'] = imageUrl;
    data['quantity'] = quantity;
    data['originalPrice'] = originalPrice;
    data['discountPrice'] = discountPrice;
    data['checked'] = checked;
    return data;
  }
}

class CartItem {
  String title;
  String description;
  double price;
  double originalPrice;
  int quantity;
  String imageUrl;
  bool checked;
  bool selected;

  CartItem(
      {required this.title,
      required this.description,
      required this.price,
      required this.originalPrice,
      required this.quantity,
      required this.imageUrl,
      required this.checked,
      required this.selected});

  CartItem copyWith(
      {String? title,
      String? description,
      double? price,
      double? originalPrice,
      int? quantity,
      String? imageUrl,
      bool? checked,
      bool? selected}) {
    return CartItem(
        title: title ?? this.title,
        description: description ?? this.description,
        price: price ?? this.price,
        originalPrice: originalPrice ?? this.originalPrice,
        quantity: quantity ?? this.quantity,
        imageUrl: imageUrl ?? this.imageUrl,
        checked: checked ?? this.checked,
        selected: selected ?? this.selected);
  }
}
