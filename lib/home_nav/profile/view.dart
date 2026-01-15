import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';
import '../../widget/custom_list_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> profileData = [
      {
        'icon': Icons.person,
        'title': 'Profile',
      },
      {
        'icon': Icons.settings,
        'title': 'Settings',
      },
      {
        'icon': Icons.email,
        'title': 'Contact',
      },
      {
        'icon': Icons.share,
        'title': 'Share App',
      },
      {
        'icon': Icons.help,
        'title': 'Help',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
          child: Column(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: AppColor.greyColor300,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.grey,
                        size: 90,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Emilys",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: profileData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 13.0),
                      child: CustomListTile(
                        icon: profileData[index]['icon'],
                        title: profileData[index]['title'],
                        onTap: () {},
                      ),
                    );
                  },
                ),
              ),

              TextButton(onPressed: (){},
              child: Text("Sign Out", style: TextStyle(
                color: AppColor.warmOrange,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
