import 'dart:io';

import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

class NetworkImageWithPlaceholder extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final Duration timeoutDuration;

  const NetworkImageWithPlaceholder({
    Key? key,
    required this.height,
    this.width = 100,
    required this.imageUrl,
    this.timeoutDuration = const Duration(seconds: 3),
  }) : super(key: key);

  bool isNetworkUrl(String url) {
    return url.startsWith('http') || url.startsWith('https');
  }

  @override
  Widget build(BuildContext context) {
    String placeholder = 'assets/images/empty_image.jpg';

    Widget imageWidget = isNetworkUrl(imageUrl)
        ? FutureBuilder(
            future: loadImageWithTimeout(),
            builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting ||
                  snapshot.hasError ||
                  !snapshot.hasData ||
                  !snapshot.data!) {
                return buildImageTapWrapper(
                    context,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        placeholder,
                        height: height,
                        width: width,
                        fit: BoxFit.fill,
                      ),
                    ));
              } else {
                return buildImageTapWrapper(
                  context,
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: FadeInImage.assetNetwork(
                      placeholder: placeholder,
                      image: imageUrl,
                      height: height,
                      width: width,
                      fit: BoxFit.fill,
                      imageErrorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          placeholder,
                          height: height,
                          width: width,
                          fit: BoxFit.fill,
                        );
                      },
                    ),
                  ),
                );
              }
            },
          )
        : buildImageTapWrapper(
            context,
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                placeholder,
                height: height,
                width: width,
                fit: BoxFit.fill,
              ),
            ),
          );

    return imageWidget;
  }

  Widget buildImageTapWrapper(BuildContext context, Widget child) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            double rotationAngle = 0;
            return StatefulBuilder(
              builder: (context, setState) => Dialog(
                backgroundColor: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InteractiveViewer(
                        panEnabled: true,
                        minScale: 1,
                        maxScale: 5,
                        child: Transform.rotate(
                          angle: rotationAngle,
                          child: isNetworkUrl(imageUrl)
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    imageUrl,
                                    errorBuilder: (context, error,
                                            stackTrace) =>
                                        Image.asset(
                                            'assets/images/empty_image.jpg'),
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                      "assets/images/empty_image.jpg"),
                                ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                rotationAngle +=
                                    90 * 3.1416 / 180; // Rotate 90 degrees
                              });
                            },
                            icon: const Icon(Icons.rotate_right),
                            label: const Text("Rotate"),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded),
                            label: const Text("Close"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
      child: child,
    );
  }

  Future<bool> loadImageWithTimeout() async {
    try {
      final client = HttpClient();
      client.connectionTimeout = timeoutDuration;

      final request = await client.getUrl(Uri.parse(imageUrl));
      final response = await request.close();

      return response.statusCode == 200 &&
          response.headers.contentType?.mimeType.startsWith('image/') == true;
    } catch (e) {
      return false;
    }
  }
}

// Without the Image-Tap-Wrapper Show-Dialog
class NetworkImageController extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final Duration timeoutDuration;

  const NetworkImageController({
    Key? key,
    required this.height,
    this.width = 80,
    required this.imageUrl,
    this.timeoutDuration = const Duration(seconds: 3),
  }) : super(key: key);

  bool isNetworkUrl(String url) {
    return url.startsWith('http') || url.startsWith('https');
  }

  @override
  Widget build(BuildContext context) {
    if (isNetworkUrl(imageUrl)) {
      return FutureBuilder(
        future: loadImageWithTimeout(),
        builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Image.asset(
              'assets/images/empty_image.jpg',
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          } else if (snapshot.hasError ||
              !snapshot.hasData ||
              !snapshot.data!) {
            return Image.asset(
              'assets/images/empty_image.jpg',
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          } else {
            return FadeInImage.assetNetwork(
              placeholder: 'assets/images/empty_image.jpg',
              image: imageUrl, // Network image URL
              height: height,
              width: width,
              fit: BoxFit.fill,
              imageErrorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/images/empty_image.jpg',
                  height: height,
                  width: width,
                  fit: BoxFit.fill,
                );
              },
            );
          }
        },
      );
    } else {
      return Image.asset("assets/images/empty_image.jpg",
          height: height, width: width, fit: BoxFit.fill);
    }
  }

  Future<bool> loadImageWithTimeout() async {
    try {
      final client = HttpClient();
      client.connectionTimeout = timeoutDuration;

      final request = await client.getUrl(Uri.parse(imageUrl));
      final response = await request.close();
      // print("Status code: ${response.statusCode}");
      // print("Content-Type: ${response.headers.contentType}");

      return response.statusCode == 200 &&
          response.headers.contentType?.mimeType.startsWith('image/') == true;
    } catch (e) {
      // print("Image loading failed: $e");
      return false;
    }
  }

  /* Future<bool> loadImageWithTimeout() async {
    try {
      await NetworkAssetBundle(Uri.parse(imageUrl))
          .load(imageUrl)
          .timeout(timeoutDuration);
      return true;
    } catch (error) {
      return false;
    }
  } */
}
