import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../../Order_Management_Page/Components/data_controller.dart';
import '../../Shop_Management_Page/Components/get_latitude_longitude.dart';
import 'api_url_links.dart';
import 'check_internet_connection.dart';
import 'slidable_custom_widget.dart';

class TestingScreen extends StatefulWidget {
  const TestingScreen({super.key});

  @override
  State<TestingScreen> createState() => _TestingScreenState();
}

class _TestingScreenState extends State<TestingScreen> {
  bool isSavedPassword = false, isHidden = true;

  TextEditingController userIdController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final GlobalKey<FormState> userIdKey = GlobalKey<FormState>();
  final GlobalKey<FormState> passKey = GlobalKey<FormState>();

  bool checkValidation() {
    if (userIdKey.currentState!.validate() &&
        passKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  bool isLoading = true;

  getCustomersAndProductsFromDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      bool gettingProducts = await getAllProductItems();
      if (gettingProducts) {
        bool getAllCustomerData = await getAllCustomers(savedToken);
        if (getAllCustomerData) {
          setState(() {
            allCustomerLists;
            allCustomerNameLists;
            allProducts;
            productItemLists;
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
        }
      }
    }
    // getLocation();
  }

  getLocation() async {
    Position position = await getGeoLocationPosition();
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark place = placemarks[0];
    String region = place.locality.toString();
    String postalcode = place.postalCode.toString();
    debugPrint(
        "Latitude: ${position.latitude}, Longitude: ${position.longitude}, Region: $region, Postal-Code: $postalcode");
  }

  final List<String> images = [
    "assets/images/im1.jpg",
    "assets/images/im2.jpg",
    "assets/images/im3.jpg",
    "assets/images/im4.jpg",
  ];

  @override
  void initState() {
    // getCustomersAndProductsFromDataController();
    super.initState();
  }

  final List<String> items = List.generate(10, (index) => 'Item $index');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing Screen'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: CustomSlidable(
              index: index,
              slideDirection: SlideDirection.leftToRight,
              actions: [
                SlidableAction(
                  icon: Icons.delete,
                  color: Colors.red,
                  label: 'Delete',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Deleted ${items[index]}')),
                    );
                  },
                ),
                SlidableAction(
                  icon: Icons.edit,
                  color: Colors.blue,
                  label: 'Edit',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Edit ${items[index]}')),
                    );
                  },
                ),
              ],
              child: Container(
                height: 60,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.grey.shade200,
                child: Text(items[index]),
              ),
            ),
          );
        },
      ),
    );
  }
}


/* 
body: isLoading
          ? SkeletonListView(
              itemCount: allCustomerNameLists.length,
              skeletonItemsDesign: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.3,
                        height: 14,
                        color: Colors.grey.shade300,
                        margin: const EdgeInsets.only(bottom: 8),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: 14,
                        color: Colors.grey.shade300,
                      )
                    ],
                  )
                ],
              ))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Wrap(
                    children: [
                      for (var product in allProducts)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(product.xdesc!),
                        ),
                    ],
                  ),
                  defaultSearchAnchor(itemLists: allCustomerNameLists),
                ],
              ),
            ), */