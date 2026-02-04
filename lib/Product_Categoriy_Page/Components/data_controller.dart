import 'package:dio/dio.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import 'data_model.dart';

List<ProductDetailsModel> imageDetailLists = [];
List<Products> allSubCategoryProducts = [];

Future<bool> getAllProductCategoryItems() async {
  final response = await dio.get(getAllProductCategoryUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ));

  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      // String newBaseUrl = 'http://192.168.1.99:3000/sales/';

      for (int i = 0; i < result["products"].length; i++) {
        ProductDetailsModel dataModelProducts =
            ProductDetailsModel.fromJson(result["products"][i]);
            dataModelProducts.subcategories?.forEach((subcategory) {
          subcategory.products?.forEach((product) {
            /* product.xlinks =
                Products.updateImageUrlBase(product.xlinks!, newBaseUrl); */
            allSubCategoryProducts.add(product);
            // print(allSubCategoryProducts);
          });
        });
        imageDetailLists.add(dataModelProducts);
        // print("Products $i: $imageDetailLists");
      }

      return true;
    } else {
      for (int i = 0; i < imageDetails.length; i++) {
        ProductDetailsModel dataModelProducts =
            ProductDetailsModel.fromJson(imageDetails[i]);
        imageDetailLists.add(dataModelProducts);
      }
      throw Exception('Something went wrong!, Failed to load data!!');
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

List<Map<String, dynamic>> imageDetails = [
  {
    "id": "item-000001",
    "title": 'SB Trading Fan',
    "image_url": "assets/images/fan.jpg",
    "description":
        "A modern ceiling fan with sleek blades, perfect for cooling rooms during hot weather.",
    "category_name": "Home Appliances",
    "original_price": 200.00,
    "discount_price": 180.00,
    "stock": 101
  },
  {
    "id": "item-000002",
    "title": 'Higer 1.5 Ton AC',
    "image_url": "assets/images/ac.jpg",
    "description":
        "A wall-mounted air conditioner unit, ideal for maintaining a cool temperature in your home.",
    "category_name": "Appliances",
    "original_price": 150000.00,
    "discount_price": 120000.00,
    "stock": 10
  },
  {
    "id": "item-000003",
    "title": 'Black Waterproof Bag',
    "image_url": "assets/images/bag.jpg",
    "description":
        "A stylish and durable backpack suitable for school, work, or travel.",
    "category_name": "Accessories",
    "original_price": 700.00,
    "discount_price": 550.00,
    "stock": 41
  },
  {
    "id": "item-000004",
    "title": 'TANSE Bottle - 1 Liter',
    "image_url": "assets/images/bottle.png",
    "description":
        "A reusable water bottle, designed to keep your drinks cold for hours.",
    "category_name": "Accessories",
    "original_price": 202.00,
    "discount_price": 150.00,
    "stock": 195
  },
  {
    "id": "item-000005",
    "title": 'Asus Core i7 11Gen 16/512 14inch',
    "image_url": "assets/images/laptop.jpg",
    "description":
        "A high-performance laptop with a sleek design, perfect for work or entertainment.",
    "category_name": "Electronics",
    "original_price": 180000.00,
    "discount_price": 165000.00,
    "stock": 68
  },
  {
    "id": "item-000006",
    "title": 'No Image Available',
    "image_url": "assets/images/no-image.jpeg",
    "description":
        "Placeholder image indicating that no specific image is available.",
    "category_name": "Miscellaneous",
    "original_price": 0.00,
    "discount_price": 0.00,
    "stock": 001
  },
  {
    "id": "item-000007",
    "title": 'iPhone 13 Pro',
    "image_url": "assets/images/mobile.png",
    "description":
        "A modern smartphone with a high-resolution display and advanced features.",
    "category_name": "Electronics",
    "original_price": 80000.00,
    "discount_price": 73000.00,
    "stock": 46
  },
  {
    "id": "item-000008",
    "title": 'A4 Tech FB10CS',
    "image_url": "assets/images/mouse.jpg",
    "description":
        "A wireless computer mouse, designed for precision and comfort during use.",
    "category_name": "Electronics",
    "original_price": 300.00,
    "discount_price": 255.00,
    "stock": 35
  },
  {
    "id": "item-000009",
    "title": 'Titan Watch 17',
    "image_url": "assets/images/watch.jpg",
    "description":
        "A stylish wristwatch with a leather band and analog display, suitable for any occasion.",
    "category_name": "Accessories",
    "original_price": 1500.00,
    "discount_price": 1250.00,
    "stock": 62
  },
  {
    "id": "item-000010",
    "title": 'Rupsha TV Limited For Eid Utensil',
    "image_url": "assets/images/tv.jpg",
    "description":
        "A flat-screen television with high-definition display, perfect for home entertainment.",
    "category_name": "Electronics",
    "original_price": 60000.00,
    "discount_price": 55000.00,
    "stock": 71
  }
];
