import "package:elevate_app/Custom_Widgets/Buttons/text_button_gradient.dart";
import 'package:elevate_app/Custom_Widgets/Buttons/texxt_button.dart';
import "package:elevate_app/Custom_Widgets/Header/elevate_header.dart";
import "package:elevate_app/Custom_Widgets/Text/custom_text.dart";
import "package:elevate_app/Custom_Widgets/User_Widgets/user_description.dart";
import "package:elevate_app/Custom_Widgets/User_Widgets/user_education.dart";
import "package:elevate_app/Custom_Widgets/User_Widgets/user_skill.dart";
import "package:elevate_app/Custom_Widgets/User_Widgets/user_socialMedia.dart";
import "package:elevate_app/Custom_Widgets/User_Widgets/user_work.dart";
import "package:elevate_app/Pages/User_Screens/Company_Screens/Company_Dashboard_Screens/company_message_screen.dart";
import "package:elevate_app/Pages/User_Screens/Company_Screens/Company_Dashboard_Screens/company_view_user_post.dart";
import "package:elevate_app/Pages/User_Screens/Company_Screens/Company_Dashboard_Screens/company_portfolio_check.dart";
import "package:elevate_app/Resources/Colors/Solid_Colors/solid_colors.dart";
import "package:flutter/material.dart";
import 'package:flutter/services.dart';

/*StatelessWidget: UserProfileScreen
└── Scaffold (extendBodyBehindAppBar: true)
    └── AnnotatedRegion<SystemUiOverlayStyle>
        └── Container (height: infinity, color: white)
            └── SingleChildScrollView
                └── Column
                    ├── Stack(
              children: [
                ElevateHeader(
                  title: "",
                  subTitle: "",
                  titleSize: 40,
                  subtitleSize: 25,
                ),
                Positioned(
                  top: 170,
                  right: 120,
                  child: TexxtButton(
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
                ),
              ],
            )
                    ├── Padding
                    │   └── UserDescription (imageURL, name, shortDescription, stats)
                    └── Padding
                        └── Column (crossAxisAlignment: start)
                            ├── Row (ABOUT ME + Update Button)
                            │   ├── CustomText ("ABOUT ME")
                            │   ├── SizedBox (width: 75)
                            │   └── IconTextButton ("Update Profile")
                            ├── SizedBox (height: 12)
                            ├── CustomText (About Description)
                            ├── SizedBox (height: 22)
                            ├── UserSocialmedia (city, country, email, phone)
                            ├── SizedBox (height: 22)
                            ├── Container (Experience Level Card)
                            │   └── Center
                            │       └── Column
                            │           ├── CustomText ("EXPERIENCE LEVEL")
                            │           ├── SizedBox (height: 8)
                            │           └── CustomText ("3-5 Year Experience")
                            ├── SizedBox (height: 22)
                            ├── CustomText ("EDUCATION")
                            ├── SizedBox (height: 15)
                            ├── Column
                            │   ├── UserEducation
                            │   ├── SizedBox (height: 15)
                            │   ├── UserEducation
                            │   ├── SizedBox (height: 15)
                            │   └── UserEducation
                            ├── SizedBox (height: 22)
                            ├── CustomText ("SKILL")
                            ├── SizedBox (height: 15)
                            ├── Column
                            │   ├── UserSkill
                            │   ├── SizedBox (height: 15)
                            │   └── UserSkill
                            ├── SizedBox (height: 22)
                            ├── CustomText ("WORK")
                            ├── SizedBox (height: 15)
                            └── Column
                                ├── UserWork
                                ├── SizedBox (height: 15)
                                └── UserWork */

class CompanyViewEmployeeProfile extends StatefulWidget {
  final String employeeName;
  const CompanyViewEmployeeProfile({super.key, required this.employeeName});

  @override
  State<CompanyViewEmployeeProfile> createState() =>
      _CompanyViewEmployeeProfileState();
}

class _CompanyViewEmployeeProfileState
    extends State<CompanyViewEmployeeProfile> {
  bool isFollowing = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Container(
          height: double.infinity,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    ElevateHeader(
                      title: "Your Digital Identity",
                      subTitle: "Account Control Center",
                      titleSize: 20,
                      subtitleSize: 25,
                      showBackButton: true,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5.0, right: 5),
                  child: UserDescription(
                    imageURL:
                        'lib/Resources/Images/Profile_Images/ahtisham_Profile_image.jpg',
                    name: widget.employeeName,
                    shortDescription: "Backend Developer",
                    skills: 10,
                    followers: 238,
                    followings: 101,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 30,
                    horizontal: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextButtonGradient(
                              text: isFollowing ? "Unfollow" : "Follow",
                              height: 50,
                              textSize: 14,
                              textWeight: FontWeight.w400,
                              borderRadius: 50,
                              onTap: () {
                                setState(() {
                                  isFollowing = !isFollowing;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: TexxtButton(
                              text: "Message",
                              height: 50,
                              textSize: 14,
                              textColor: Colors.black,
                              textWeight: FontWeight.w500,
                              borderRadius: 50,
                              backgroundColor: Colors.transparent,
                              borderColor: Colors.black,
                              borderWidth: 1,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CompanyMessageScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      TexxtButton(
                        text: "Remove Employee",
                        height: 50,
                        width: double.infinity,
                        textSize: 14,
                        textColor: ElevateColor.gray,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        backgroundColor: Colors.transparent,
                        borderColor: ElevateColor.gray,
                        borderWidth: 1,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${widget.employeeName} has been removed from working employees.',
                              ),
                            ),
                          );
                          Navigator.pop(context);
                        },
                      ),
                      SizedBox(height: 30),
                      CustomText(
                        text: "ABOUT ME",
                        fontSize: 20,
                        color: ElevateColor.lightgray,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.left,
                        lineHeight: 1.0,
                      ),
                      SizedBox(height: 12),
                      CustomText(
                        text:
                            "I’m web designer, I work in programs like figma, adobe photoshop, adobe illustratoI’m web designer, I work in programs like figma, adobe photoshop, adobe illustrator",
                        fontSize: 13,
                        color: ElevateColor.whitegray,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.justify,
                        lineHeight: 1.3,
                      ),
                      SizedBox(height: 22),
                      UserSocialmedia(
                        city: "Lahore",
                        country: "Pakistan",
                        email: "se.ahtisham@gmail.com",
                        phone: "03000000000",
                      ),

                      SizedBox(height: 22),
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 233, 233, 233),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                text: "EXPERIENCE LEVEL",
                                fontSize: 20,
                                color: ElevateColor.lightgray,
                                fontWeight: FontWeight.bold,
                                textAlign: TextAlign.left,
                                lineHeight: 1.0,
                              ),
                              SizedBox(height: 8),
                              CustomText(
                                text: "3-5 Year Experience",
                                fontSize: 12,
                                color: ElevateColor.lightgray,
                                fontWeight: FontWeight.w300,
                                textAlign: TextAlign.left,
                                lineHeight: 1.0,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 22),
                      CustomText(
                        text: "EDUCATION",
                        fontSize: 20,
                        color: ElevateColor.lightgray,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.left,
                        lineHeight: 1.0,
                      ),

                      SizedBox(height: 15),
                      Column(
                        children: [
                          UserEducation(
                            text: 'Matriculation in Computer Science',
                            subText: 'Milli Foundation High School, lahore',
                            iconData: Icons.backpack_outlined,
                            iconSize: 25,
                          ),
                          SizedBox(height: 15),
                          UserEducation(
                            text: 'Intermediate of Computer Science',
                            subText: 'Govt. Shalimar college, lahore',
                            iconData: Icons.book_outlined,
                            iconSize: 25,
                          ),
                          SizedBox(height: 15),
                          UserEducation(
                            text: 'Bachelor of Software Engineering',
                            subText: 'University of Management and Technology ',
                            iconData: Icons.school_outlined,
                            iconSize: 25,
                          ),
                        ],
                      ),
                      SizedBox(height: 22),
                      CustomText(
                        text: "SKILL",
                        fontSize: 20,
                        color: ElevateColor.lightgray,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.left,
                        lineHeight: 1.0,
                      ),

                      SizedBox(height: 15),
                      Column(
                        children: [
                          UserSkill(
                            title: 'Java Development',
                            subtitle: 'Experienced Coding',
                            imagePath: 'lib/Resources/Images/Badges/gold.png',
                            year: '2025',
                          ),

                          SizedBox(height: 15),
                          UserSkill(
                            title: 'Python',
                            subtitle: 'Experienced Coding',
                            imagePath: 'lib/Resources/Images/Badges/silver.png',
                            year: '2025',
                          ),
                        ],
                      ),
                      SizedBox(height: 22),
                      CustomText(
                        text: "WORK",
                        fontSize: 20,
                        color: ElevateColor.lightgray,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.left,
                        lineHeight: 1.0,
                      ),

                      SizedBox(height: 15),
                      Column(
                        children: [
                          UserWork(
                            title: 'Junior Software Engineer',
                            subtitle: 'Devsinc, Lahore Pakistan',
                            iconData: Icons.person_outline,
                            startDate: "2022",
                            endDate: null, // Current Job
                          ),

                          SizedBox(height: 15),
                          UserWork(
                            title: 'Junior Software Engineer',
                            subtitle: 'Devsinc, Lahore Pakistan',
                            iconData: Icons.person_outline,
                            startDate: "2022",
                            endDate: "2026",
                          ),
                        ],
                      ),
                      SizedBox(height: 40),
                      TextButtonGradient(
                        text: "View Portfolio",
                        height: 50,
                        textSize: 14,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyPortfolioCheck(
                                userName: widget.employeeName,
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 15),
                      TexxtButton(
                        text: "View Posts",
                        height: 50,
                        textSize: 14,
                        textColor: ElevateColor.gray,
                        textWeight: FontWeight.w400,
                        borderRadius: 50,
                        backgroundColor: Colors.transparent,
                        borderColor: ElevateColor.gray,
                        borderWidth: 1,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CompanyViewUserPost(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
