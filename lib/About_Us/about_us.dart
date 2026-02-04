import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../Custom_Widgets/Native/app_modules.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  String facebookLink = "https://www.facebook.com/dotbdsolutions";
  String webLink = "https://dotbdsolutions.com";

  showSnackBarAlart(String messageText) {
    return Get.showSnackbar(GetSnackBar(
      // title: "title",
      // message: messageText,
      // icon: Icon(Icons.error_outline_rounded, color: Colors.red),
      maxWidth: screenWidth * 0.7,
      barBlur: 4,
      messageText: Center(child: Text(messageText)),
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      margin: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      padding: const EdgeInsets.all(8),
      backgroundColor: const Color.fromARGB(255, 158, 177, 187),
      duration: const Duration(seconds: 2),
      borderRadius: 5,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Us"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Column(
            children: [
              // firstBox(), secondBox()
              _buildCard(
                title: 'Contact With Us',
                subtitle:
                    "Please feel free to contact with us. Our team will response in a very short time.",
                children: [
                  _buildContactRow(
                    icon: Icons.location_on,
                    iconColor: Colors.red[600],
                    title: 'Our Location:',
                    content:
                        'SEL Trident Tower, 57 Purana Paltan Line, Anjuman Mufidul Islam Sarak, Dhaka',
                  ),
                  _buildContactRow(
                    icon: Icons.email,
                    iconColor: Colors.orange[600],
                    title: 'Email Us:',
                    content: 'support@dotbdsolutions.com',
                  ),
                  _buildContactRow(
                    icon: Icons.phone,
                    iconColor: Colors.green[600],
                    title: 'Call Us:',
                    content: '+880 9617171533', // 9614501160
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Section: Social Links
              _buildCard(
                title: 'Social Links',
                subtitle: '',
                children: [
                  _buildSocialLinkRow(
                    icon: Icons.web,
                    iconColor: Colors.pink[700],
                    link: webLink,
                    onTap: () async {
                      await Clipboard.setData(ClipboardData(text: webLink));
                      showSnackBarAlart("Link Copied to Cliipboard!");
                    },
                  ),
                  const SizedBox(height: 0),
                  _buildSocialLinkRow(
                    icon: Icons.facebook,
                    iconColor: Colors.indigo[600],
                    link: facebookLink,
                    onTap: () async {
                      await Clipboard.setData(
                          ClipboardData(text: facebookLink));
                      showSnackBarAlart("Link Copied to Cliipboard!");
                    },
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Section: Company Info
              _buildCard(
                title: 'Company Information',
                subtitle: '',
                children: [
                  _buildInfoRow(
                    heading: 'Company Name:',
                    content: 'Dot BD Solutions Limited',
                  ),
                  Divider(color: Colors.grey[300]),
                  _buildInfoRow(
                    heading: 'Who Are We?',
                    content:
                        "A learning & development Institution for those who want to establish their future career in the IT sector, Graphic Design, Digital Marketing, Web Development, Computer Programing, and more with English Speaking Courses to achieve their lifelong dream.",
                  ),
                  Divider(color: Colors.grey[300]),
                  _buildInfoRow(
                    heading: 'Build Your Dreams:',
                    content:
                        'Join us to unlock your potential and achieve your career goals.',
                  ),
                  const SizedBox(height: 16),
                  _buildImageGallery(),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    heading: 'Copy Right:',
                    content:
                        "Copyright © 2025\nAll Rights Reserved by DBSL Company.",
                  ),
                ],
              ),
              // Footer Section
              /* Center(
              child: Text(
                "Copyright © 2024\nAll Rights Reserved by DBSL Company",
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ), */
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(2, 2, 2, 2),
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 133, 129, 129).withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: appColor1,
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(color: Colors.grey[700], fontSize: 14),
            ),
          ],
          Divider(color: Colors.grey[300]),
          ...children,
        ],
      ),
    );
  }

  // Helper: Contact Row
  Widget _buildContactRow({
    required IconData icon,
    required Color? iconColor,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: '$title\n',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                children: [
                  TextSpan(
                    text: content,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper: Social Link Row
  Widget _buildSocialLinkRow({
    required IconData icon,
    required Color? iconColor,
    required String link,
    required Function() onTap,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            link,
            style: TextStyle(
              color: Colors.blueGrey[700],
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.copy, color: iconColor),
          onPressed: onTap,
        ),
      ],
    );
  }

  // Helper: Image Gallery
  Widget _buildImageGallery() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCustomImageBox('assets/images/im1.jpg'),
        _buildCustomImageBox('assets/images/im2.jpg'),
        _buildCustomImageBox('assets/images/im3.jpg'),
        _buildCustomImageBox('assets/images/im4.jpg'),
      ],
    );
  }

  Widget _buildInfoRow({required String heading, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomImageBox(String imagePath) {
    return Container(
      width: screenHeight * 0.085,
      height: screenHeight * 0.085,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(
          color: appColor1,
          width: 2, // Thickness of the extra border
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
