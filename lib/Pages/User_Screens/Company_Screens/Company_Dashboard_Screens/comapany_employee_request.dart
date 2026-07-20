import 'package:elevate_app/Custom_Widgets/Header/elevate_header.dart';
import 'package:elevate_app/Custom_Widgets/Search_Bar/custom_search_bar.dart';
import 'package:elevate_app/Custom_Widgets/Buttons/texxt_button.dart';
import 'package:elevate_app/Custom_Widgets/Text/custom_text.dart';
import 'package:elevate_app/Custom_Widgets/Text/icon_text.dart';
import 'package:elevate_app/Custom_Widgets/Tiles/employee_request_tile.dart';
import 'package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart';
import 'package:flutter/material.dart';

class ComapanyEmployeeRequest extends StatefulWidget {
  const ComapanyEmployeeRequest({super.key});

  @override
  State<ComapanyEmployeeRequest> createState() => _ComapanyEmployeeRequestState();
}

class _ComapanyEmployeeRequestState extends State<ComapanyEmployeeRequest> {
  bool showRequest = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 243, 243, 243),
      body: Column(
        children: [
          ElevateHeader(
            title: "Employee Requests",
            subTitle: "Manage your team",
            titleSize: 25,
            subtitleSize: 14,
            showBackButton: true,
          ),
          Expanded(
          child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconText(
                text: "Explore Request",
                iconData: Icons.people,
                textWeight: FontWeight.w600,
                iconSize: 25,
                textSize: 17,
              ),
              SizedBox(height: 25),
              CustomSearchBar(
                hintText: "Muhammad Ahtisham",
                backgroundColor: ElevateColor.white,
                width: double.infinity,
                height: 50,
                textSize: 15,
              ),
              SizedBox(height: 10),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (showRequest)
                        EmployeeRequestTile(
                          height: 120,
                          width: double.infinity,
                          backgroundColor: ElevateColor.white,
                          borderRadius: 20,
                          imageURL:
                              'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                          name: 'Muhammad Ahtisham',
                          shortDescription: 'Software Engineer',
                          acceptonTap: () {
                            setState(() {
                              showRequest = false;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Request Accepted!')),
                            );
                          },
                          rejectonTap: () {
                            setState(() {
                              showRequest = false;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Request Rejected!')),
                            );
                          },
                        ),
                      if (!showRequest)
                        Padding(
                          padding: const EdgeInsets.only(top: 50.0),
                          child: Center(
                            child: CustomText(
                              text: "No more requests.",
                              fontSize: 16,
                              color: ElevateColor.gray,
                            ),
                          ),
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
