import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';


bool isConnectedToInternet = true;
// bool? isConnectedToInternet;

Future<bool> checkInternetConnection() async {
  final ConnectivityResult connectivityResult =
      await Connectivity().checkConnectivity();
  if (connectivityResult == ConnectivityResult.mobile ||
      connectivityResult == ConnectivityResult.wifi ||
      connectivityResult == ConnectivityResult.ethernet) {
    debugPrint("Connected to internet!");
    return true;
  } else if (connectivityResult == ConnectivityResult.vpn ||
      connectivityResult == ConnectivityResult.bluetooth) {
    debugPrint("Connected to VPN!");
    return true;
  } /* else if (connectivityResult.contains(ConnectivityResult.none)) {
    debugPrint("No internet connection!");
    showSnackBarAlart(false, "No internet connection!");
  } */
  else {
    debugPrint("No internet connection!");
    return false;
  }
}
