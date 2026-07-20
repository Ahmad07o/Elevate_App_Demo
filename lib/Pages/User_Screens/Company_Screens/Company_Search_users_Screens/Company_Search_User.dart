import 'package:elevate_app/Custom_Widgets/Search_Bar/custom_search_bar.dart';
import 'package:elevate_app/Custom_Widgets/Buttons/texxt_button.dart';
import 'package:elevate_app/Custom_Widgets/Text/icon_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/short_description_round_circle_icon_tile.dart';
import 'package:elevate_app/Pages/User_Screens/Company_Screens/Company_Search_users_Screens/company_view_profile.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';

import 'package:flutter/material.dart';

class CompanySearchUser extends StatelessWidget {
  const CompanySearchUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TexxtButton(
              text: "Back",
              width: 120,
              height: 50,
              textSize: 12,
              textWeight: FontWeight.w500,
              textColor: const Color.fromARGB(255, 255, 255, 255),
              backgroundColor: const Color.fromARGB(224, 114, 114, 114),
              borderColor: const Color(0xFF8B8B8B),
              borderRadius: 80,
              borderWidth: 1,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      backgroundColor: const Color.fromARGB(255, 243, 243, 243),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconText(
                text: "Explore Profiles",
                iconData: Icons.people_alt_outlined,
                textWeight: FontWeight.w600,
                iconSize: 25,
                textSize: 17,
              ),
              SizedBox(height: 25),
              CustomSearchBar(
                hintText: "Muhammad Ahtisham",
                backgroundColor: ElevateColor.white,
                width: 330,
                height: 50,
                textSize: 15,
              ),
              SizedBox(height: 15),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ShortDescriptionRoundCircleIconTile(
                        height: 80,
                        width: 330,
                        backgroundColor: ElevateColor.white,
                        borderRadius: 20,
                        imageURL:
                            'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                        name: 'Muhammad Ahtisham',
                        shortDescription: 'Flutter Developer',
                        iconData: Icons.arrow_forward,
                        iconSize: 24,
                        iconColor: Colors.white,
                        circleSize: 50,
                        circleColor: ElevateColor.lightgray,
                        borderWidth: 2,
                        borderColor: ElevateColor.lightgray,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyViewProfile(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 5),

                      ShortDescriptionRoundCircleIconTile(
                        height: 80,
                        width: 330,
                        backgroundColor: ElevateColor.white,
                        borderRadius: 20,
                        imageURL:
                            'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                        name: 'Muhammad Ahtisham',
                        shortDescription: 'Flutter Developer',
                        iconData: Icons.arrow_forward,
                        iconSize: 24,
                        iconColor: Colors.white,
                        circleSize: 50,
                        circleColor: ElevateColor.lightgray,
                        borderWidth: 2,
                        borderColor: ElevateColor.lightgray,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyViewProfile(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 5),
                      ShortDescriptionRoundCircleIconTile(
                        height: 80,
                        width: 330,
                        backgroundColor: ElevateColor.white,
                        borderRadius: 20,
                        imageURL:
                            'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                        name: 'Muhammad Ahtisham',
                        shortDescription: 'Flutter Developer',
                        iconData: Icons.arrow_forward,
                        iconSize: 24,
                        iconColor: Colors.white,
                        circleSize: 50,
                        circleColor: ElevateColor.lightgray,
                        borderWidth: 2,
                        borderColor: ElevateColor.lightgray,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyViewProfile(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 5),
                      ShortDescriptionRoundCircleIconTile(
                        height: 80,
                        width: 330,
                        backgroundColor: ElevateColor.white,
                        borderRadius: 20,
                        imageURL:
                            'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                        name: 'Muhammad Ahtisham',
                        shortDescription: 'Flutter Developer',
                        iconData: Icons.arrow_forward,
                        iconSize: 24,
                        iconColor: Colors.white,
                        circleSize: 50,
                        circleColor: ElevateColor.lightgray,
                        borderWidth: 2,
                        borderColor: ElevateColor.lightgray,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyViewProfile(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 5),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
