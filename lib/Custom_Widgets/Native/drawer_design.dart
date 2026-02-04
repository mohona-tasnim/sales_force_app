import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Cart_Page/Main_Screen/cart_products_screen.dart';
import '../../Image_Processing/image_data_controller.dart';
import '../../Login_Page/Main_Screen/login_screen_new.dart';
import '../../Product_Categoriy_Page/Main_Screen/categories_screen.dart';
import '../../Settings_Page/Main_Screen/settings_screen.dart';
import '../../User_Profile_Page/Main_Screen/user_profile_screen.dart';
import 'app_modules.dart';

Widget drawerDesign(
    {required BuildContext context,
    required GlobalKey<ScaffoldState> drawerKey,
    required ImageController imageController,
    required String userName,
    required String userEmail,
    required String userNumber}) {
  return SafeArea(
    child: Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 0, 0, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  appColor1.withOpacity(0.4), // lighter at the top
                  appColor1.withOpacity(0.7),
                  appColor1 // deeper at the bottom
                ],
                stops: const [0.2, 0.5, 1.0],
              ),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: CircleAvatar(
                    backgroundColor: Colors.redAccent,
                    radius: 20,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () {
                        drawerKey.currentState!.closeDrawer();
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Obx(
                  () => CircleAvatar(
                    radius: 45,
                    backgroundImage: imageController.profileImage.value != null
                        ? MemoryImage(imageController.profileImage.value!)
                        : const AssetImage("assets/icons/user.png")
                            as ImageProvider,
                    backgroundColor: Colors.grey[200],
                  ),
                ),
                const SizedBox(height: 12),
                Text(userName,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 4),
                Text(userNumber,
                    style:
                        const TextStyle(fontSize: 14, color: Colors.white70)),
                const SizedBox(height: 2),
                Text(userEmail,
                    style:
                        const TextStyle(fontSize: 14, color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                buildDrawerItem(
                    icon: Icons.person,
                    label: "Profile",
                    onTap: () => Get.to(const UserProfileScreen())),
                buildDrawerItem(
                    icon: Icons.dashboard,
                    label: "Products",
                    onTap: () => Get.to(const ProductCategoryScreen())),
                buildDrawerItem(
                    icon: Icons.shopping_cart_checkout_rounded,
                    label: "Cart",
                    onTap: () => Get.to(const CartProductsScreen())),
                buildDrawerItem(
                    icon: Icons.settings,
                    label: "Settings",
                    onTap: () => Get.to(const SettingsScreen())),
                buildDrawerItem(
                    icon: Icons.logout_outlined,
                    label: "Logout",
                    onTap: () => Get.to(const LoginScreenNew())),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              "© 2025 DBSL Company\nAll Rights Reserved",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget buildDrawerItem(
    {required IconData icon,
    required String label,
    required VoidCallback onTap}) {
  return ListTile(
    leading: Icon(icon, color: appColor1),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
    trailing:
        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
    onTap: onTap,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    horizontalTitleGap: 8,
  );
}
