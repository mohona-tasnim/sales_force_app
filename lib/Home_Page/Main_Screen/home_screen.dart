import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Create_Customer_Page/Main_Screen/create_customer_screen.dart';
import 'package:sales_force/Custom_Widgets/Native/app_closing_alert.dart';
import 'package:sales_force/Custom_Widgets/Native/error_alart_dialog.dart';
import 'package:sales_force/Custom_Widgets/Native/fl_charts.dart';
import 'package:sales_force/Custom_Widgets/Native/gradient_text.dart';
import 'package:sales_force/Order_Management_Page/Main_Screen/order_management_screen.dart';
import 'package:sales_force/Product_Categoriy_Page/Main_Screen/categories_screen.dart';
import 'package:sales_force/Settings_Page/Main_Screen/settings_screen.dart';
import 'package:sales_force/User_Profile_Page/Main_Screen/user_profile_screen.dart';

import '../../Collection_Page/Main_Screen/collection_screen.dart';
import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/drawer_design.dart';
import '../../Custom_Widgets/Native/testing_screen.dart';
import '../../Image_Processing/image_data_controller.dart';
import '../../Login_Page/Main_Screen/login_screen_new.dart';
import '../../Shop_Management_Page/Main_Screen/shop_management_screen.dart';
import '../Components/card_designs.dart';
import '../../Custom_Widgets/Native/legend_item.dart';
import '../Components/sales_target_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = '';
  final ImageController imageController = Get.find();
  double leadTarget = 0,
      totalLead = 0,
      salesTarget = 0,
      totalSales = 0,
      ownTarget = 0,
      totalOwn = 0,
      totalCollectionAmount = 0;
  late Animation<Color?> colorAnimation;
  GlobalKey<ScaffoldState> drawerKey = GlobalKey<ScaffoldState>();

  getStorageDataFromController() async {
    userName = getStorageData.read("xfullname") ?? "";
    leadTarget = double.parse(getStorageData.read("lead_target").toString());
    totalLead = double.parse(getStorageData.read("total_lead").toString());
    salesTarget = double.parse(getStorageData.read("sales_target").toString());
    totalSales = double.parse(getStorageData.read("total_sales").toString());
    ownTarget = double.parse(getStorageData.read("own_target").toString());
    totalOwn = double.parse(getStorageData.read("total_own").toString());
    totalCollectionAmount =
        double.parse(getStorageData.read("xpaidamount").toString());

    setState(() {});
  }

  @override
  void initState() {
    imageController.loadImageFromStorage(ImageType.profile);
    super.initState();
    getStorageDataFromController();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        appClosingAlert(
            context: context,
            message: "Are you sure you want to logout?",
            onAgreeButton: () {
              Get.to(const LoginScreenNew());
            });
      },
      child: Scaffold(
        key: drawerKey,
        backgroundColor: appColor1,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    topHomeRowSection(),
                    const SizedBox(height: 20),
                    welcomingRowSection(),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildInfoCard('Leads', totalLead.toString(),
                            Icons.shop_2_outlined, () {
                          Get.to(const ShopManagementScreen());
                        }),
                        const SizedBox(width: 8),
                        buildInfoCard('Collection', '৳$totalCollectionAmount',
                            Icons.add_chart_outlined, () {
                          Get.to(const CollectionScreen());
                        }),
                        /* buildInfoCard(
                            'Sales', '৳$totalSales', Icons.add_chart_outlined,
                            () {
                          Get.to(const SaleManagementScreen());
                          // showErrorDialog(context, "Not Available Right Now!");
                        }), */
                      ],
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildTabButton('All Products', () {
                            Get.to(const ProductCategoryScreen());
                          }),
                          buildTabButton('Orders Management', () {
                            Get.to(const OrderMamangementScreen());
                          }),
                          buildTabButton('Own Lead', () {
                            Get.to(const CreateCustomerScreen());
                          }),
                          buildTabButton('Testing', () {
                            Get.to(const TestingScreen());
                            // showErrorDialog(context, "Not Available Right Now!");
                          }),
                          /* buildTabButton('Sales Management', () {
                            // showErrorDialog(context, "Not Available Right Now!");
                            Get.to(const SaleManagementScreen());
                          }),
                          buildTabButton('Return', () {
                            showErrorDialog(context, "Not Available Right Now!");
                            // Get.to(const RequestManagementScreen());
                          }),
                          buildTabButton('Notifications', () {
                            showErrorDialog(context, "Not Available Right Now!");
                          }), */
                          buildTabButton('Settings', () {
                            Get.to(const SettingsScreen());
                          })
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        gradientText(
                            text: "Performance Overview", fontSize: 20),
                        PerformancePieChart(
                          leadTarget: leadTarget <= 0 ? 1 : leadTarget,
                          totalLead: totalLead <= 0 ? 1 : totalLead,
                          salesTarget: salesTarget <= 0 ? 1 : salesTarget,
                          totalSales: totalSales <= 0 ? 1 : totalSales,
                          ownTarget: ownTarget <= 0 ? 1 : ownTarget,
                          totalOwn: totalOwn <= 0 ? 1 : totalOwn,
                        ),
                        const SizedBox(height: 10),
                        Card(
                          elevation: 4,
                          color: Colors.white.withOpacity(0.9),
                          shadowColor: Colors.white,
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                            child: Row(
                              children: [
                                generateStaticLineChart(
                                    leadTarget: leadTarget,
                                    totalLead: totalLead,
                                    ownTarget: ownTarget,
                                    totalOwn: totalOwn),
                                const SizedBox(width: 20),
                                const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    LegendItem(
                                      color: Colors.red,
                                      label: "Traget",
                                    ),
                                    LegendItem(
                                        color: Colors.green, label: "Achieved"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TargetAchievedCardDesign(
                            achieved: totalSales, target: salesTarget),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        drawer: drawerDesign(
            context: context,
            drawerKey: drawerKey,
            imageController: imageController,
            userName: userName,
            userEmail: savedUserEmail,
            userNumber: savedUserMobile),
      ),
    );
  }

  topHomeRowSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
            onTap: () {
              drawerKey.currentState!.openDrawer();
            },
            child: const Icon(Icons.menu, color: Colors.white, size: 28)),
        const Text(
          'Home',
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
            onTap: () {
              appClosingAlert(
                  context: context,
                  message: "Are you sure you want to logout?",
                  onAgreeButton: () {
                    imageController.deleteImage(ImageType.profile);
                    Get.to(const LoginScreenNew());
                  });
            },
            child: const Icon(Icons.logout_outlined,
                color: Colors.white, size: 28))
      ],
    );
  }

  welcomingRowSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome,',
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade300,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              userName,
              maxLines: 1,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  overflow: TextOverflow.clip,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Obx(
          () => GestureDetector(
            onTap: () => Get.to(const UserProfileScreen()),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: imageController.profileImage.value != null
                  ? MemoryImage(imageController.profileImage.value!)
                      as ImageProvider
                  : const AssetImage("assets/icons/user.png"),
            ),
          ),
        ),
      ],
    );
  }
}
