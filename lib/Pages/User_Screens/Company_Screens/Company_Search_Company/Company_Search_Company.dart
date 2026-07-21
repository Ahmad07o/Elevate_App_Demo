import 'package:elevate_app/Custom_Widgets/Header/elevate_header.dart';
import 'package:elevate_app/Custom_Widgets/Search_Bar/custom_search_bar.dart';
import 'package:elevate_app/Custom_Widgets/Text/icon_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/experience_white_black_full.dart';
import 'package:elevate_app/Pages/User_Screens/Company_Screens/Company_Search_Company/Compnay_View_Company_Profile.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';
import 'package:flutter/material.dart';

class CompanySearchCompany extends StatelessWidget {
  const CompanySearchCompany({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 243, 243, 243),
      body: Column(
        children: [
          ElevateHeader(
            title: "Explore Companies",
            subTitle: "Find competitor insights",
            titleSize: 25,
            subtitleSize: 14,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconText(
                    text: "Explore Companies",
                    iconData: Icons.people_alt_outlined,
                    textWeight: FontWeight.w600,
                    iconSize: 25,
                    textSize: 17,
                  ),
                  SizedBox(height: 25),
                  CustomSearchBar(
                    hintText: "TechNova Inc.",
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
                          ExperienceWhiteBlackFull(
                            tileHeight: 110,
                            imageURL:
                                'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
                            name: 'TechNova Inc.',
                            shortDescription: 'FinTech',
                            experience: 'New York, USA',
                            iconData: Icons.arrow_outward,
                            iconSize: 24,
                            iconColor: Colors.white,
                            circleSize: 40,
                            circleColor: ElevateColor.lightgray,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CompnayViewCompanyProfile(),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 5),

                          ExperienceWhiteBlackFull(
                            tileHeight: 110,
                            imageURL:
                                'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
                            name: 'TechNova Inc.',
                            shortDescription: 'FinTech',
                            experience: 'New York, USA',
                            iconData: Icons.arrow_outward,
                            iconSize: 24,
                            iconColor: Colors.white,
                            circleSize: 40,
                            circleColor: ElevateColor.lightgray,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CompnayViewCompanyProfile(),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 5),
                          ExperienceWhiteBlackFull(
                            tileHeight: 110,
                            imageURL:
                                'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
                            name: 'TechNova Inc.',
                            shortDescription: 'FinTech',
                            experience: 'New York, USA',
                            iconData: Icons.arrow_outward,
                            iconSize: 24,
                            iconColor: Colors.white,
                            circleSize: 40,
                            circleColor: ElevateColor.lightgray,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CompnayViewCompanyProfile(),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 5),
                          ExperienceWhiteBlackFull(
                            tileHeight: 110,
                            imageURL:
                                'lib/Resources/Images/Profile_Images/Company_Logo.jpg',
                            name: 'TechNova Inc.',
                            shortDescription: 'FinTech',
                            experience: 'New York, USA',
                            iconData: Icons.arrow_outward,
                            iconSize: 24,
                            iconColor: Colors.white,
                            circleSize: 40,
                            circleColor: ElevateColor.lightgray,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CompnayViewCompanyProfile(),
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
        ],
      ),
    );
  }
}
