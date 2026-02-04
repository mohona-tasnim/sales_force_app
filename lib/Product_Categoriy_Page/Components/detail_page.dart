import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/Native/app_modules.dart';

import '../../Cart_Page/Main_Screen/cart_products_screen.dart';
import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/gesture_buttons.dart';
import '../../Custom_Widgets/Native/networkimage_with_placeholder.dart';
import '../../Custom_Widgets/Native/show_snackbar.dart';
import '../../Local_DB/cart_local_db.dart';
import 'dash_line_divider.dart';
import 'data_controller.dart';

class DetailPage extends StatefulWidget {
  final List argumentData;
  const DetailPage({super.key, required this.argumentData});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int totalItem = 1, totalCartItem = 0;
  String? itemCode, title, imageUrl, description, categoryName, userEmail;
  double? originalPrice, discountPrice;
  List<dynamic> cartListData = [].obs;
  var key1 = GlobalKey(), key2 = GlobalKey();
  bool isItemInWishList = false, isLoading = true;

  getDetailsFromPreviousPage() {
    userEmail = getStorageData.read("xemail") ?? "";
    setState(() {
      userEmail;
      itemCode = widget.argumentData[0]["id"];
      title = widget.argumentData[0]["title"];
      imageUrl = widget.argumentData[0]["image_url"];
      description = widget.argumentData[0]["description"];
      // categoryName = widget.argumentData[0]["category_name"];
      originalPrice = widget.argumentData[0][
          "original_price"]; // double.parse(widget.argumentData[0]["original_price"]);
      discountPrice = widget.argumentData[0][
          "discount_price"]; // double.parse(widget.argumentData[0]["discount_price"]);
      allSubCategoryProducts;
    });
    debugPrint(
        "$itemCode title:$title des:$description $originalPrice $discountPrice $imageUrl");
    queryToGetAllLocalData();
  }

  @override
  void initState() {
    getDetailsFromPreviousPage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Badge(
              alignment: Alignment.topRight,
              // offset: const Offset(5.0, 5.0),
              padding: EdgeInsets.only(
                  left: totalCartItem > 10 ? 5 : 7,
                  right: totalCartItem > 10 ? 5 : 7),
              largeSize: 24,
              label:
                  Text(totalCartItem > 99 ? "99+" : totalCartItem.toString()),
              child: IconButton(
                  onPressed: () {
                    Get.to(const CartProductsScreen());
                    // queryToGetAllLocalData();
                  },
                  icon: const Icon(Icons.add_shopping_cart_outlined)),
            ),
          )
        ],
      ),
      // backgroundColor: appBackgroundColor,
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: screenWidth * 0.95,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                topImageShowing(),
                SizedBox(
                  height: screenHeight * 0.01,
                ),
                const DashLineDivider(),
                SizedBox(
                  height: screenHeight * 0.01,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description == null
                          ? "No Description Available"
                          : description.toString(),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    Text(
                        title == null ? "No Title Available" : title.toString(),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey)),
                  ],
                ),
                amountAndQtyRow(),
                SizedBox(height: screenHeight * 0.01),
                cartRowButton(),
                SizedBox(height: screenHeight * 0.02),
                const Text("Related Products",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                allSubCategoryProducts.isEmpty
                    ? emptyDataShowingWidget(
                        icon: Icons.list_alt_outlined,
                        message: "No Products Available!")
                    : GridView.count(
                        key: key2,
                        crossAxisCount: 2,
                        padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                        childAspectRatio: (screenWidth * 0.45 / 215),
                        shrinkWrap: true,
                        primary: false,
                        children: List.generate(allSubCategoryProducts.length,
                            (index) {
                          // int itemIndex = index % imageDetails.length;
                          return relatedProductImageCard(
                              allSubCategoryProducts[index].xlinks.toString(),
                              allSubCategoryProducts[index].xdesc.toString(),
                              "৳${allSubCategoryProducts[index].xstdcost.toString()}",
                              "৳${allSubCategoryProducts[index].xstdprice.toString()}",
                              () {
                            setState(() {
                              itemCode = allSubCategoryProducts[index]
                                  .xitem
                                  .toString();
                              title = allSubCategoryProducts[index]
                                  .xdesc
                                  .toString();
                              imageUrl = allSubCategoryProducts[index]
                                  .xlinks
                                  .toString();
                              description = allSubCategoryProducts[index]
                                  .xlong
                                  .toString();
                              /* categoryName =
                              allSubCategoryProducts[index]["category_name"].toString(); */
                              originalPrice = double.parse(
                                  allSubCategoryProducts[index]
                                      .xstdcost
                                      .toString());
                              discountPrice = double.parse(
                                  allSubCategoryProducts[index]
                                      .xstdprice
                                      .toString());

                              queryToGetAllLocalData();
                              totalItem = 1;
                              Scrollable.ensureVisible(key1.currentContext!);
                            });
                          });
                        }))
              ],
            ),
          ),
        ),
      ),
    );
  }

  maximumLimit() {
    return showCustomizedSnackBar(
        context, "You can add only 100 item at a time!",
        isError: true);
  }

  changeImageLoadingState() {
    return Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  void queryToGetAllLocalData() async {
    cartListData.clear();
    final allRows = await AddToCartLocalDB.instance.queryAllRows();
    for (final row in allRows) {
      cartListData.add(row);
    }

    setState(() {
      cartListData;
      totalCartItem = cartListData.length; // + 99;
    });
  }

  topImageShowing() {
    return SizedBox(
      key: key1,
      height: screenHeight * 0.27,
      child: NetworkImageWithPlaceholder(
        height: 120,
        width: screenWidth,
        imageUrl: productImageUrl + imageUrl!,
      ),
    );
  }

  amountAndQtyRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Text(
            "৳${originalPrice!.toStringAsFixed(2)}",
            style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.lineThrough),
          ),
          const SizedBox(
            width: 16,
          ),
          Text("৳${discountPrice!.toStringAsFixed(2)}",
              style: const TextStyle(
                  fontSize: 14,
                  color: Colors.orange,
                  fontWeight: FontWeight.bold)),
        ]),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(Icons.remove, color: Colors.white)),
              onTap: () {
                if (totalItem <= 1) {
                  setState(() {
                    totalItem = 1;
                  });
                } else {
                  setState(() {
                    totalItem--;
                  });
                }
              },
            ),
            Text(
              totalItem.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            GestureDetector(
              child: Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
              onTap: () {
                if (totalItem == 100) {
                  maximumLimit();
                } else {
                  setState(() {
                    totalItem++;
                  });
                }
              },
            ),
          ],
        ),
      ],
    );
  }

  cartRowButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureButtonWithIcon(
            onTap: () async {

              int itemIndexNumber = 0;
              for (int i = 0; i < cartListData.length; i++) {
                if (cartListData[i]["itemCode"].toString() ==
                    itemCode.toString()) {
                  itemIndexNumber = i;
                } else {
                  itemIndexNumber = 0;
                }
              }

              if (cartListData.isEmpty) {
                // Add an item to Local DB

                Map<String, dynamic> row = {
                  AddToCartLocalDB.itemCode: itemCode,
                  AddToCartLocalDB.title: title,
                  // AddToCartLocalDB.categoryName: categoryName,
                  AddToCartLocalDB.description: description,
                  AddToCartLocalDB.imageUrl: imageUrl,
                  AddToCartLocalDB.quantity: totalItem,
                  AddToCartLocalDB.originalPrice: originalPrice,
                  AddToCartLocalDB.discountPrice: discountPrice,
                  AddToCartLocalDB.checked: 0
                };
                await AddToCartLocalDB.instance.insert(row);

                queryToGetAllLocalData();

                // ignore: use_build_context_synchronously
                showCustomizedSnackBar(
                    context, "Item successfully added to the cart!");
                setState(() {
                  totalCartItem++;
                  cartListData;
                });
              } else {
                // checking that add to cart item is same or not
                if (cartListData[itemIndexNumber]["itemCode"].toString() ==
                    itemCode.toString()) {
                  showCustomizedSnackBar(
                      context, "Item already added to the cart!",
                      isError: true);
                } else {
                  // Adding another item in local DB

                  Map<String, dynamic> row = {
                    AddToCartLocalDB.itemCode: itemCode,
                    AddToCartLocalDB.title: title,
                    // AddToCartLocalDB.categoryName: categoryName,
                    AddToCartLocalDB.description: description,
                    AddToCartLocalDB.imageUrl: imageUrl,
                    AddToCartLocalDB.quantity: totalItem,
                    AddToCartLocalDB.originalPrice: originalPrice,
                    AddToCartLocalDB.discountPrice: discountPrice,
                    AddToCartLocalDB.checked: 0
                  };
                  await AddToCartLocalDB.instance.insert(row);

                  queryToGetAllLocalData();

                  // ignore: use_build_context_synchronously
                  showCustomizedSnackBar(
                      context, "New item successfully added to the cart!");
                  setState(() {
                    totalItem = 1;
                    totalCartItem++;
                    cartListData;
                  });
                }
              }
            },
            width: screenWidth * 0.4,
            text: "Add to Cart",
            icon: Icons.shopping_cart_outlined),
        Container(),
      ],
    );
  }

  relatedProductImageCard(String imageUrl, String heading, String orginalPrice,
      String discountPrice, Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // width: screenWidth * 0.42,
        margin: const EdgeInsets.all(4),
        // padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            offset: const Offset(1, 1),
            spreadRadius: 4,
            blurRadius: 6,
            color: Colors.black.withOpacity(0.1),
          )
        ], color: Colors.white, borderRadius: BorderRadius.circular(5)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            NetworkImageController(
              height: 120,
              width: screenWidth,
              imageUrl: productImageUrl + imageUrl.toString(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
              child: Column(
                children: [
                  Text(heading,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(orginalPrice,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough)),
                      Text(discountPrice,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
