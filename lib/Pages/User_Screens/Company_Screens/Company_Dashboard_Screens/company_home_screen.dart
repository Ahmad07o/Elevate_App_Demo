import 'package:elevate_app/Custom_Widgets/Buttons/circle_icon_button.dart';
import 'package:elevate_app/Custom_Widgets/Header/elevate_header.dart';
import 'package:elevate_app/Custom_Widgets/Search_Bar/custom_search_bar.dart';
import 'package:elevate_app/Custom_Widgets/Text/custom_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/short_description_round_circle_icon_tile.dart';
import 'package:elevate_app/Pages/User_Screens/Company_Screens/Company_Dashboard_Screens/Company_View_Employee_Profile.dart';
import 'package:elevate_app/Pages/User_Screens/Company_Screens/Company_Dashboard_Screens/comapany_employee_request.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CompanyHomeScreen extends StatelessWidget {
  const CompanyHomeScreen({super.key});

  static const List<String> _employeeNames = [
    'Ahtisham',
    'Ahtisham',
    'Ahtisham',
    'Ahtisham',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color.fromARGB(255, 241, 241, 241),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Column(
          children: [
            ElevateHeader(
              title: "Dashboard",
              subTitle: "Manage Employees in one place",
              showBackButton: true,
              titleSize: 25,
              subtitleSize: 14,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomSearchBar(
                            hintText: "Search Employee",
                            backgroundColor: ElevateColor.white,
                            height: 50,
                            textSize: 15,
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleIconButton(
                          iconData: Icons.person_add,
                          circleSize: 50,
                          circleColor: ElevateColor.lightgray,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ComapanyEmployeeRequest(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    CustomText(
                      text: "WORKING EMPLOYEE",
                      fontSize: 18,
                      color: ElevateColor.gray,
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.left,
                      lineHeight: 1.3,
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: _employeeNames.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return ShortDescriptionRoundCircleIconTile(
                            height: 80,
                            width: double.infinity,
                            backgroundColor: ElevateColor.white,
                            borderRadius: 12,
                            imageURL:
                                'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                            name: _employeeNames[index],
                            shortDescription: 'Software Engineer',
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
                                  builder: (context) =>
                                      CompanyViewEmployeeProfile(),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
