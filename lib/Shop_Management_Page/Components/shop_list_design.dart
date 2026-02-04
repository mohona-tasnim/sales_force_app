import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Activity_Track/Main_Screen/activity_track.dart';
import 'package:sales_force/Custom_Widgets/Native/networkimage_with_placeholder.dart';

import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/rich_text_style.dart';

class ShopListItem extends StatelessWidget {
  final int status;
  final int leadid;
  final String shopName;
  final String shopImage;
  final String ownerName;
  final String ownerMobile;
  final String shopType;
  final String shopAddress;
  final String district;
  final String thana;
  final Function(String) onStatusUpdate;
  final Function() onUpdate;
  final Function() onDelete;

  const ShopListItem(
      {super.key,
      required this.status,
      required this.leadid,
      required this.shopName,
      required this.shopImage,
      required this.ownerName,
      required this.ownerMobile,
      required this.shopType,
      required this.shopAddress,
      required this.district,
      required this.thana,
      required this.onStatusUpdate,
      required this.onUpdate,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(ActivityTrackScreen(argumentsData: [
        {
          "leadid": leadid,
          "shopName": shopName,
          "ownerName": ownerName,
          "ownerMobile": ownerMobile,
          "shopType": shopType,
          "shopAddress": shopAddress,
          "district": district,
          "thana": thana,
          "status": status
        }
      ])),
      child: Container(
        margin: const EdgeInsets.only(top: 4, bottom: 4),
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: appColor1.withOpacity(0.2),
                spreadRadius: 0,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
            border: const Border(
              top: BorderSide(color: appColor1, width: 8),
            ),
            borderRadius: BorderRadius.circular(5),
            color: Colors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: NetworkImageWithPlaceholder(
                  height: 110,
                  width: 90,
                  imageUrl: "http://192.168.10.15:3000/sales/image/$shopImage"),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 24,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        PopupMenuButton(
                          constraints: const BoxConstraints(
                            minWidth: 0,
                            minHeight: 0,
                          ),
                          padding: EdgeInsets.zero,
                          position: PopupMenuPosition.under,
                          // icon: const Icon(Icons.more_vert_rounded, color: Colors.blue),
                          onSelected: onStatusUpdate,
                          /* (changedStatus) async {
                            if (isConnectedToInternet) {
                              bool success = false;
      
                              success = await updateLeadStatusDataController(
                                context: context,
                                leadId: leadid,
                                salesmanId: savedUserId,
                                status: changedStatus == 'Communicating'
                                    ? 2
                                    : changedStatus == 'Lost'
                                        ? 0
                                        : 1,
                                token: savedToken,
                              );
                              if (success) {
                                status = changedStatus == 'Communicating'
                                    ? 2
                                    : changedStatus == 'Lost'
                                        ? 0
                                        : 1;
                              }
                            } else {
                              // ignore: use_build_context_synchronously
                              noInternetDialog(context);
                            }
                          }, */
                          itemBuilder: (BuildContext context) {
                            return [
                              const PopupMenuItem(
                                value: 'Communicating',
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 8,
                                      backgroundColor: Colors.orange,
                                    ),
                                    SizedBox(width: 8),
                                    Text('Communicating'),
                                  ],
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'Won',
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 8,
                                      backgroundColor: Colors.green,
                                    ),
                                    SizedBox(width: 8),
                                    Text('Won'),
                                  ],
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'Lost',
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 8,
                                      backgroundColor: Colors.red,
                                    ),
                                    SizedBox(width: 8),
                                    Text('Lost'),
                                  ],
                                ),
                              ),
                            ];
                          },
                          child: CircleAvatar(
                            radius: 10,
                            backgroundColor: status == 2
                                ? Colors.orange
                                : status == 1
                                    ? Colors.green
                                    : Colors.red,
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton(
                          constraints: const BoxConstraints(
                            minWidth: 0,
                            minHeight: 0,
                          ),
                          padding: EdgeInsets.zero,
                          position: PopupMenuPosition.under,
                          child: const Icon(Icons.more_vert_rounded,
                              color: Colors.blue),
                          onSelected: (String value) async {},
                          itemBuilder: (BuildContext context) {
                            return [
                              PopupMenuItem(
                                value: 'Edit',
                                onTap: onUpdate,
                                child: const Row(
                                  children: [
                                    Icon(Icons.edit_outlined,
                                        color: Colors.blue),
                                    SizedBox(width: 8),
                                    Text('Edit',
                                        style: TextStyle(color: Colors.blue)),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 'Delete',
                                onTap: onDelete,
                                child: const Row(
                                  children: [
                                    Icon(Icons.delete_forever_rounded,
                                        color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Delete',
                                        style: TextStyle(color: Colors.red)),
                                  ],
                                ),
                              ),
                            ];
                          },
                        ),
                      ],
                    ),
                  ),
                  /* Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                          onTap: onUpdate,
                          child: const Icon(Icons.edit_outlined,
                              color: Colors.blue)),
                      const SizedBox(width: 12),
                      GestureDetector(
                          onTap: onDelete,
                          child: const Icon(Icons.delete_forever_rounded,
                              color: Colors.red)),
                    ],
                  ), */
                  Text(shopName,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.green)),
                  informationRichText("Owner: ", ownerName),
                  informationRichText("Mobile: ", ownerMobile),
                  informationRichText("Shop Type: ", shopType),
                  informationRichText("Address: ", shopAddress),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/* class ShopListItem extends StatelessWidget {
  final String shopName;
  final String ownerName;
  final String ownerMobile;
  final String shopType;
  final String shopAddress;
  final Function() onPressed;

  const ShopListItem(
      {super.key,
      required this.shopName,
      required this.ownerName,
      required this.ownerMobile,
      required this.shopType,
      required this.shopAddress,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: appColor1.withOpacity(0.2),
              spreadRadius: 0,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          border: const Border(
            left: BorderSide(color: appColor1, width: 8),
          ),
          borderRadius: BorderRadius.circular(5),
          color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(shopName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green)),
                informationRichText("Owner: ", ownerName),
                informationRichText("Mobile: ", ownerMobile),
                informationRichText("Shop Type: ", shopType),
                informationRichText("Address: ", shopAddress),
              ],
            ),
          ),
          GestureDetector(
              onTap: onPressed, child: const Icon(Icons.edit_outlined))
        ],
      ),
    );
  }
} */