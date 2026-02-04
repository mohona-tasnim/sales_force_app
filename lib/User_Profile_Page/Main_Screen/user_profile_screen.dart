import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/rich_text_style.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Image_Processing/image_data_controller.dart';
import '../../Image_Processing/image_taking.dart';
import '../Components/data_controller.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final ImageController imageController = Get.find();
  String userId = "";

  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  getStorageDataFromController() {
    setState(() {
      userId = getStorageData.read("xsalesmanid") ?? "";
      nameController.text = getStorageData.read("xfullname") ?? "";
      mobileController.text = getStorageData.read("xmobile") ?? "";
      emailController.text = getStorageData.read("xemail") ?? "";
      addressController.text = getStorageData.read("xaddress") ?? "";
    });
  }

  @override
  void initState() {
    imageController.loadImageFromStorage(ImageType.profile);
    super.initState();
    getStorageDataFromController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),
              Stack(children: [
                Obx(() => Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: gradientColors,
                      ),
                      child: CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.transparent,
                        child: CircleAvatar(
                          backgroundImage: imageController.profileImage.value !=
                                  null
                              ? MemoryImage(imageController.profileImage.value!)
                                  as ImageProvider
                              : const AssetImage("assets/icons/user.png"),
                          radius: 50,
                        ),
                      ),
                    )),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            builder: ((builder) => showingImageBottomSheet(
                                context, ImageType.profile)));
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                            color: Colors.blueGrey, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt_outlined,
                            size: 18, color: Colors.white),
                      ),
                    ))
              ]),
              const SizedBox(height: 10),
              informationRichText("User ID: ", userId),
              const SizedBox(height: 30),
              textInputField(textController: nameController, labelText: "Name"),
              const SizedBox(height: 10),
              numberInputField(
                  textController: mobileController, labelText: "Mobile"),
              const SizedBox(height: 10),
              textInputField(
                  textController: emailController, labelText: "Email Address"),
              const SizedBox(height: 10),
              textInputField(
                  textController: addressController, labelText: "Address"),
              const SizedBox(height: 20),
              ElevatedTextButton(
                  text: "Update Profile",
                  onTap: () async {
                    isConnectedToInternet = await checkInternetConnection();
                    if (isConnectedToInternet) {
                      // ignore: use_build_context_synchronously
                      profileUpdateDataController(
                          context: context,
                          salesmanId: savedUserId,
                          nameController: nameController,
                          numberController: mobileController,
                          emailController: emailController,
                          addressController: addressController,
                          token: savedToken);
                    } else {
                      // ignore: use_build_context_synchronously
                      noInternetDialog(context);
                    }
                  })
            ],
          ),
        ),
      ),
    );
  }
}
