import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/Native/app_modules.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/networkimage_with_placeholder.dart';
import '../Components/data_controller.dart';
import '../Components/data_model.dart';
import '../Components/detail_page.dart';

class ProductCategoryScreen extends StatefulWidget {
  const ProductCategoryScreen({super.key});

  @override
  State<ProductCategoryScreen> createState() => _ProductCategoryScreenState();
}

class _ProductCategoryScreenState extends State<ProductCategoryScreen> {
  bool isLoading = true;
  Future<void>? products;
  int? selectCategoryIndex;
  String selectCategoryName = "";
  List<dynamic> categoryNames = [], categoryIcons = [], subCategoryNames = [];

  ScrollController scrollController = ScrollController(
    initialScrollOffset: 7,
    keepScrollOffset: true,
  );

  getProductsFromDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      bool success = await getAllProductCategoryItems();
      if (success) {
        getCategories();
      }
    }
  }

  Map<String, String> uniqueCategories = {},
      uniqueCategoriesIcon = {},
      uniqueSubCategories = {};
  getCategories() {
    for (var item in imageDetailLists) {
      if (!uniqueCategories.containsKey(item.xcat)) {
        if (item.xcat != null) {
          uniqueCategories[item.xcat!] = item.xcat!;
        }
      }
    }
    categoryNames = uniqueCategories.values.toList();
    //print(categoryNames);

    if (categoryNames.isNotEmpty) {
      setState(() {
        selectCategoryName = categoryNames.first;
        selectCategoryIndex = 0;
      });
      findSubCategories(selectCategoryName);
    }
  }

  Map<String, List<Products>> subCategoryProducts = {};
  findSubCategories(String categoryname) {
    setState(() {
      subCategoryNames.clear();
      uniqueSubCategories.clear();
      subCategoryProducts.clear();
    });

    for (var item in imageDetailLists) {
      if (item.xcat == selectCategoryName) {
        if (item.subcategories != null) {
          for (var subCategory in item.subcategories!) {
            if (!uniqueSubCategories.containsKey(subCategory.xtypeitem)) {
              uniqueSubCategories[subCategory.xtypeitem!] =
                  subCategory.xtypeitem!;
            }

            // Always reinitialize the product list for each sub-category
            subCategoryProducts[subCategory.xtypeitem!] = [];

            // Now add the products for the sub-category
            if (subCategory.products != null) {
              subCategoryProducts[subCategory.xtypeitem!]!
                  .addAll(subCategory.products!);
            }
          }
        }
      }
    }

    subCategoryNames = uniqueSubCategories.values.toList();
    // print(subCategoryNames);

    // Automatically show products of the first sub-category
    if (subCategoryNames.isNotEmpty) {
      setState(() {
        selectCategoryName = subCategoryNames.first;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    // imageDetailLists;
    super.initState();
    getProductsFromDataController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SizedBox(
              height: screenHeight,
              child: categoryNames.isEmpty
                  ? emptyDataShowingWidget(
                      icon: Icons.list_alt_outlined,
                      message: "No products to show!")
                  : Row(
                      children: [
                        categoryNameListView(),
                        showSubProductsInGridView()
                      ],
                    ),
            ),
    );
  }

  categoryNameListView() {
    return Container(
      // margin: const EdgeInsets.all(2),
      padding: const EdgeInsets.all(3),
      width: screenWidth * 0.25,
      height: screenHeight,
      color: Colors.grey.withOpacity(0.2),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: categoryNames.length,
          controller: scrollController,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectCategoryIndex = index;
                  selectCategoryName = categoryNames[index];

                  findSubCategories(selectCategoryName);
                });
              },
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  side: selectCategoryIndex == index
                      ? const BorderSide(color: Colors.blue, width: 2.0)
                      : const BorderSide(color: Colors.white, width: 1.0),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Column(
                    children: [
                      Image.asset('assets/images/empty_image.jpg'),
                      Text(
                        categoryNames.isEmpty
                            ? ""
                            : categoryNames[index].toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 10),
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }

  showSubProductsInGridView() {
    return Container(
      height: screenHeight,
      width: screenWidth * 0.75,
      color: Colors.white,
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: subCategoryNames.length,
        itemBuilder: (context, subCategoryIndex) {
          // Get the sub-category name
          String subCategoryName = subCategoryNames[subCategoryIndex];

          // Fetch the list of products for this sub-category
          List<Products> products = subCategoryProducts[subCategoryName] ?? [];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                " 🎁 $subCategoryName",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              GridView.builder(
                itemCount: products.length,
                padding: const EdgeInsets.only(left: 6, right: 6),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: (screenWidth * 0.3 / 170),
                    mainAxisSpacing: 4.0,
                    crossAxisSpacing: 4.0),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, productIndex) {
                  Products product = products[productIndex];

                  return GestureDetector(
                    onTap: () {
                      Get.to(DetailPage(argumentData: [
                        {
                          "id": products[productIndex].xitem.toString(),
                          "title": products[productIndex].xdesc.toString(),
                          "image_url": products[productIndex].xlinks.toString(),
                          "description":
                              products[productIndex].xlong.toString(),
                          "original_price": double.parse(
                              products[productIndex].xstdcost.toString()),
                          "discount_price": double.parse(
                              products[productIndex].xstdprice.toString())
                        }
                      ]));
                      // print(products[productIndex].xlinks.toString());
                    },
                    child: Column(
                      children: [
                        Container(
                            padding: const EdgeInsets.all(2),
                            margin: const EdgeInsets.fromLTRB(2, 0, 2, 0),
                            decoration: BoxDecoration(
                                color: Colors.white38,
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(1, 1),
                                    spreadRadius: 1,
                                    blurRadius: 6,
                                    color: Colors.grey.withOpacity(0.3),
                                  )
                                ],
                                /* border: Border.all(
                                    width: 0.5, color: Colors.grey.shade300), */
                                borderRadius: BorderRadius.circular(5.0)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5.0),
                              child: NetworkImageController(
                                height: screenHeight * 0.09,
                                width: double.infinity,
                                imageUrl:
                                    productImageUrl + product.xlinks.toString(),
                              ),
                            )),
                        const SizedBox(height: 4),
                        Text(
                          product.xdesc ?? 'No Title',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 11),
                        )
                      ],
                    ),
                  );
                },
              )
            ],
          );
        },
      ),
    );
  }
}
